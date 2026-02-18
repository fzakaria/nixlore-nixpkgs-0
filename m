From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-02-08
Date: Wed, 18 Feb 2026 15:40:28 +0000
Message-ID: <488406.c3921541704@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406#issuecomment-3921541704
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [x]  `python3Packages.scikit-build-core` now fails some tests on aarch64-darwin
>       (curiously it passes on x86_64-darwin)
>       [hydra.nixos.org/build/321573168](https://hydra.nixos.org/build/321573168)
>       Report says that this blocks ~1.6k jobs.
>       Maintainer: @veprbl

It wants `lipo`, some xcode developer tool conditionally on aarch64-darwin. I tried passing `darwin.binutils-unwrapped`, but that didn't change anything.
