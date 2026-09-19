From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyiceberg: 0.11.1 -> 0.12.0
Date: Sat, 19 Sep 2026 13:36:42 +0000
Message-ID: <560480.c5742317492@nixpkgs.nixlore.dev>
In-Reply-To: <560480@nixpkgs.nixlore.dev>
References: <560480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560480#issuecomment-5742317492
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this on two different hosts now when i try to nixpkgs-review:
```
https://github.com/NixOS/nixpkgs/pull/560480 failed to build: Failed to instantiate review shell derivation for caching: warning: experimental feature 'no-url-literals' has been stabilized and renamed; use 'lint-url-literals = fatal' setting instead
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'review-shell'
         whose name attribute is located at /home/pbsds/.cache/nixpkgs-review/pr-560480-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'nativeBuildInputs' of derivation 'review-shell'
         at /home/pbsds/.cache/nixpkgs-review/pr-560480-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:719:11:
          718|           depsBuildBuild = buildBuildOutputs;
          719|           nativeBuildInputs = buildHostOutputs;
             |           ^
          720|           depsBuildTarget = buildTargetOutputs;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: tensorflow-bin: unsupported configuration: x86_64-linux_314
```
