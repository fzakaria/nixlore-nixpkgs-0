From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_mixer: 1.2.12-unstable-2026-10-17 -> 1.2.12-unstable-2026-10-28
Date: Thu, 05 Nov 2026 15:09:56 +0000
Message-ID: <583652.r5787180986@nixpkgs.nixlore.dev>
In-Reply-To: <583652@nixpkgs.nixlore.dev>
References: <583652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583652#pullrequestreview-5787180986
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://sourceforge.net/p/mikmod/mikmod/ci/8f814ebfc0ca66f6471b1f448ff8b904e7d56a53/
https://sourceforge.net/p/mikmod/mikmod/ci/b5f742e4e995d7503efee695ef26f275bba4c938/
updates their external libmikmod to fix CVE-2026-111166 and CVE-2026-111165

We don't use the vendored mikmod, we can just send this.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
