From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcmi: fix build (broken hash)
Date: Thu, 28 May 2026 07:15:09 +0000
Message-ID: <524297.c4561626749@nixpkgs.nixlore.dev>
In-Reply-To: <524297@nixpkgs.nixlore.dev>
References: <524297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524297#issuecomment-4561626749
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524297`
Commit: `78e157309ea3f035ee738035be3b501d5c42b0c6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vcmi
```
error: hash mismatch in fixed-output derivation '/nix/store/204bi2cjsh4q21svwkvq6xvd8rcjkp4m-source.drv':
         specified: sha256-iV1twkoOJyUsUkq17mdTYk1YvfmUtLHdtR3H77BoNJk=
            got:    sha256-c1dOUKkZkSV/uu+QwRCi7ido0Dl9pI8hVBruMRTYIJo=
error: build of resolved derivation '/nix/store/204bi2cjsh4q21svwkvq6xvd8rcjkp4m-source.drv' failed
error: Cannot build '/nix/store/3s45mvm57dbig0yblpnadj8gsfasxnap-vcmi-1.7.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2kfsiz4iifs3hrpxl8af46lazvf9vyr3-vcmi-1.7.4
error: Build failed due to failed dependency
error: Cannot build '/nix/store/s7zhfvpz7cqwg7c52nlaq4c68daaw0ca-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gp601hlf7pc06iy46i87w37nkch9hfga-review-shell
error: Build failed due to failed dependency
```
On nix (Nix) 2.34.7
