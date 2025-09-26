From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.10 -> LTS 24.12
Date: Fri, 26 Sep 2025 20:36:28 +0000
Message-ID: <445213.c3340455459@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3340455459
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`${pname}.cabal` was a bad idea. We can fix this assumption easily, but the question is, should we? We could also gate the `sed` on a Hackage revision being present which is more conservative… https://hydra.nixos.org/build/308383396/nixlog/1
