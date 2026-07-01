From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: support dynamic modules
Date: Wed, 01 Jul 2026 11:51:26 +0000
Message-ID: <537190.c4854276838@nixpkgs.nixlore.dev>
In-Reply-To: <537190@nixpkgs.nixlore.dev>
References: <537190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537190#issuecomment-4854276838
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] The modules
> directory is pinned to an absolute $out/modules so the objects land in a
> fork-independent location; this also makes dynamic modules work on
> openresty, which installs nginx under $out/nginx.

I had to read over this a bunch of times, please rephrase this. 'Fork' has at least three different meanings. Maybe nginx variants, or 'distributions' (that's how Wikipedia does call OpenResty). It's also confusing you're talking about all variants, then the part after the semicolon only says that's what's needed to fix OpenResty. That's either an example, or the first part of the sentence should be clear enough to not need the other half.
