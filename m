From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polars: 1.42.1 -> 2.1.0, use mold linker
Date: Sat, 07 Nov 2026 14:18:17 +0000
Message-ID: <582022.c6708073400@nixpkgs.nixlore.dev>
In-Reply-To: <582022@nixpkgs.nixlore.dev>
References: <582022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582022#issuecomment-6708073400
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth so what do you think, should we go ahead with enabling mold?
My personal opinion: if it provides even just modest benefits (a few GB saved in memory use or perhaps 10% in build time) then it makes sense, if it causes trouble down the line we can always go back and disable it.
But if people feel the risk of possible breakage, even if rather minor, is not worth the hassle I can drop the mold commit from this PR.
