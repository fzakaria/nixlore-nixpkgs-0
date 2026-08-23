From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmaster: 2.2.1 -> 2.2.3
Date: Sun, 23 Aug 2026 13:51:26 +0000
Message-ID: <555696.c5386351906@nixpkgs.nixlore.dev>
In-Reply-To: <555696@nixpkgs.nixlore.dev>
References: <555696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555696#issuecomment-5386351906
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Holding this as `v2.2.3` is a pre-release upstream, with `/releases/latest` still on 2.2.1. The tag has already moved once (published 08-14, now pointing at `beafc82` from 08-21) so a further patch would reuse the same tag and break our pinned hash. I'll take this once it's stable as I had problems with Portmasters pre-release getting moved which breaks the pinned hash.
