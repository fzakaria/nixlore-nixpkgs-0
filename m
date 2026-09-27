From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nixos/hardware.fw-fanctrl + package fw-fanctrl
Date: Sun, 27 Sep 2026 14:55:36 +0000
Message-ID: <526318.rc4115797628@nixpkgs.nixlore.dev>
In-Reply-To: <526318.patch.fc06773d65fd@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev> <526318.patch.fc06773d65fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318#discussion_r4115797628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
> @@ -21,7 +22,7 @@ python3Packages.buildPythonPackage rec {
>  
>    dependencies = [ python3Packages.jsonschema ];
>  
> -  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ framework-tool ]}" ];
> +  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ frameworkToolPackage ]}" ];

```suggestion
  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ framework-tool ]}" ];
```
