From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.litex-boards: init 2025.12
Date: Fri, 30 Jan 2026 13:02:19 +0000
Message-ID: <480895.rc2746164406@nixpkgs.nixlore.dev>
In-Reply-To: <480895.patch.db5608a95f73@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev> <480895.patch.db5608a95f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895#discussion_r2746164406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15683,6 +15697,18 @@ self: super: with self; {
> [...]
> +      { };
> +
> +  pythondata-software-compiler_rt =
> +    callPackage ../development/python-modules/pythondata-software-compiler_rt
> +      { };
> +
> +  pythondata-software-picolibc =
> +    callPackage ../development/python-modules/pythondata-software-picolibc

```suggestion
    callPackage ../development/python-modules/pythondata-cpu-vexriscv-smp
      { };

  pythondata-software-compiler-rt =
    callPackage ../development/python-modules/pythondata-software-compiler-rt
      { };

  pythondata-software-picolibc =
    callPackage ../development/python-modules/pythondata-software-picolibc
```
see python language docs for normalisation
