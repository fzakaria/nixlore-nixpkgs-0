From: "SMASTER4" <SMASTER4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Sat, 20 Jun 2026 21:45:59 +0000
Message-ID: <531637.c4760077612@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637#issuecomment-4760077612
X-GitHub-Login: SMASTER4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running nixpkgs-review locally, but I got some hash mismatches. Specifically:
```
error: hash mismatch in fixed-output derivation '/nix/store/5jimbg7x5mgcy732byq21qk3fpj5afvw-bazelRepoCache.drv':
         specified: sha256-tTlUP8DcSS2lemXtDIu4QTcvi65PAM0FaU5i8XCKY7Q=
            got:    sha256-mwDHzKckBMF4RiqN7bh0Bc4yY1wEMa6SNGbvtYYA+VI=
```
and
```
error: hash mismatch in fixed-output derivation '/nix/store/g5ns96v5i7bysy36jvlfkq1x6qa17x6s-bazelRepoCache.drv':
         specified: sha256-Jk2kFih5G4xU4IRNXKKYf5Gqus2RmMI07zhMk3tXBx8=
            got:    sha256-9SsEPlW3fx6AN3+vHVCDRWY9yXwIkquDY7oL7QLycjo=
```

I am probably just doing something about pinning the Bazel Repo wrong, because I am not this experienced with using these tools.
