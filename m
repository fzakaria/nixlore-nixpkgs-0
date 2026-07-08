From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.29.0 -> 3.32.0
Date: Wed, 08 Jul 2026 11:58:13 +0000
Message-ID: <539557.rc3543709100@nixpkgs.nixlore.dev>
In-Reply-To: <539557.patch.91b37794f439@nixpkgs.nixlore.dev>
References: <539557@nixpkgs.nixlore.dev> <539557.patch.91b37794f439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539557#discussion_r3543709100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -34,14 +34,13 @@ buildGoModule rec {
> [...]
>    };
>  
>    sourceRoot = "${src.name}/src/runtime";
>  
> -  vendorHash = null;
> -
> -  dontConfigure = true;
> +  # 3.32.0 ships no vendor dir; buildGoModule vendors from go.mod/go.sum.

```suggestion
```
