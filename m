From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow configuring gmp when cross compiling
Date: Sat, 31 Jan 2026 19:08:54 +0000
Message-ID: <481162.c3829090910@nixpkgs.nixlore.dev>
In-Reply-To: <481162@nixpkgs.nixlore.dev>
References: <481162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481162#issuecomment-3829090910
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but unsure whether this could cause any regressions.

I've been cherry-picking this into my other local branches to avoid needing to use `native-bignum` and haven't spotted problems yet.
Any particular host/target combinations you'd like tested?
