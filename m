From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.29 -> LTS 24.32
Date: Thu, 12 Mar 2026 22:34:37 +0000
Message-ID: <493468.c4050667029@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468#issuecomment-4050667029
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remaining problems

- [x] GCC 15/c2hs. Needs https://github.com/NixOS/nixpkgs/pull/498799 or language-c 0.10.2
- [ ] pkgsCross.ghcjs regressed GHC 9.12.3 for some reason
- [x] grisette test suite works fine, but one case times out on Hydra needs to be skipped
- [ ] _2captcha and typed-protocols should be marked as broken (the latter can also be jailbroken: https://github.com/input-output-hk/typed-protocols/issues/81).
