From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4: move env variables into env, fix optional string
Date: Thu, 19 Feb 2026 14:50:58 +0000
Message-ID: <491920.c3927775558@nixpkgs.nixlore.dev>
In-Reply-To: <491920@nixpkgs.nixlore.dev>
References: <491920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491920#issuecomment-3927775558
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as `__structuredAttrs` is not yet enabled, moving env variables into env indeed causes no rebuild (in the trivial cases).
