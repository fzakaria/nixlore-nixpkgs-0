From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.triton: add patch to support ROCm gfx906 target
Date: Sat, 07 Mar 2026 00:59:51 +0000
Message-ID: <497412.rc2898574119@nixpkgs.nixlore.dev>
In-Reply-To: <497412.patch.d61c78f4921b@nixpkgs.nixlore.dev>
References: <497412@nixpkgs.nixlore.dev> <497412.patch.d61c78f4921b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497412#discussion_r2898574119
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -63,6 +63,7 @@ buildPythonPackage (finalAttrs: {
>        libcudaStubsDir =
>          if cudaSupport then "${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs" else null;
>      })
> +    ./0005-add-gcn5-gfx906-target.patch

```suggestion
    # Backport of https://github.com/triton-lang/triton/pull/9628 (does not apply cleanly)
    ./0005-add-gcn5-gfx906-target.patch
```
