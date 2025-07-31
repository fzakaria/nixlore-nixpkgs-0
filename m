From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-desktop: init at 7.0.120
Date: Thu, 31 Jul 2025 01:26:21 +0000
Message-ID: <429417.rc2244152528@nixpkgs.nixlore.dev>
In-Reply-To: <429417.patch.e26807b374d5@nixpkgs.nixlore.dev>
References: <429417@nixpkgs.nixlore.dev> <429417.patch.e26807b374d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429417#discussion_r2244152528
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer-desktop/package.nix b/pkgs/by-name/de/deezer-desktop/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      substituteInPlace $out/share/applications/deezer-desktop.desktop \
> +        --replace "Exec=AppRun" "Exec=${pname}"
> +
> +      cp -r ${contents}/usr/share/* $out/share
> +    '';
> +
> +  meta = {
> +    description = "An universal linux port of deezer";

```suggestion
    description = "Universal linux port of deezer";
```
