From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-bin: derive cuda-bindings from cudaPackages
Date: Sat, 03 Oct 2026 21:15:49 +0000
Message-ID: <564686.rc4174891442@nixpkgs.nixlore.dev>
In-Reply-To: <564686.patch.099118770e67@nixpkgs.nixlore.dev>
References: <564686@nixpkgs.nixlore.dev> <564686.patch.099118770e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564686#discussion_r4174891442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
> @@ -112,7 +118,7 @@ buildPythonPackage {
>      typing-extensions
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
> -    cuda-bindings
> +    cudaBindings

```suggestion
    cuda-bindings'
```
