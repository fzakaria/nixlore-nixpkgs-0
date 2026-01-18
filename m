From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow configuring gmp when cross compiling
Date: Sun, 18 Jan 2026 15:11:13 +0000
Message-ID: <481162.c3765393290@nixpkgs.nixlore.dev>
In-Reply-To: <481162@nixpkgs.nixlore.dev>
References: <481162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481162#issuecomment-3765393290
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What problem are you attempting to solve here, exactly?

Currently, cross-compilation usually fails unless `native-bignum` is used, except for `aarch64-multiplatform` for some reason.
