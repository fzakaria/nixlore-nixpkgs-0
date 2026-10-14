From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findent: add riscv64-linux support
Date: Wed, 14 Oct 2026 11:02:50 +0000
Message-ID: <573897.rc4269931338@nixpkgs.nixlore.dev>
In-Reply-To: <573897.patch.283f75434e6c@nixpkgs.nixlore.dev>
References: <573897@nixpkgs.nixlore.dev> <573897.patch.283f75434e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573897#discussion_r4269931338
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/findent/package.nix b/pkgs/by-name/fi/findent/package.nix
> @@ -13,6 +14,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-4tqLjAwZYbK8nc5MbKp5ytCSRdNjiL6h/ALE7B/YuZg=";
>    };
>  
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  
>    enableParallelBuilding = true;

```suggestion
  depsBuildBuild = [ buildPackages.stdenv.cc ];

  enableParallelBuilding = true;
```
