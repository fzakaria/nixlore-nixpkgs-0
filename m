From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: provide JavaScript CPP command for ghcjs build
Date: Fri, 31 Oct 2025 16:30:26 +0000
Message-ID: <456260.c3473883935@nixpkgs.nixlore.dev>
In-Reply-To: <456260@nixpkgs.nixlore.dev>
References: <456260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456260#issuecomment-3473883935
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make sure all commit messages confirm to the Contributing Guidelines next time!

> ghc-9.12 already contains the following in its settings:
("JavaScript CPP command","/nix/store/6vgakdfz924497pjsplj2cr4qzkg08py-emscripten-4.0.12/bin/emcc"), ("JavaScript CPP flags","-E -CC -Wno-unicode -nostdinc")
(Seems it worth adding these additional flags to my patch, in addition to -E)

It would, as I was trying to point out, be better to pick the change to the configure apparatus of GHC 9.12 onto GHC 9.10 etc. which would eliminate the workaround from our GHC Nix expression.
