From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phantom: install .desktop, fix mainProgram
Date: Thu, 29 Jan 2026 16:19:35 +0000
Message-ID: <484599.rc2742469889@nixpkgs.nixlore.dev>
In-Reply-To: <484599.patch.e6b65d007f60@nixpkgs.nixlore.dev>
References: <484599@nixpkgs.nixlore.dev> <484599.patch.e6b65d007f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484599#discussion_r2742469889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phantom/package.nix b/pkgs/by-name/ph/phantom/package.nix
> @@ -37,7 +37,11 @@ stdenv.mkDerivation {
>      runHook preInstall
>  
>      mkdir -p $out/bin
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/icons/hicolor/scalable/app

```suggestion
    mkdir -p $out/bin $out/share/applications $out/share/icons/hicolor/scalable/app
```
nit
