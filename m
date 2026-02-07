From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.scenedetect: 0.6.6 -> 0.6.7.1
Date: Sat, 07 Feb 2026 19:00:18 +0000
Message-ID: <487394.rc2777938067@nixpkgs.nixlore.dev>
In-Reply-To: <487394.patch.f454b9f0fb32@nixpkgs.nixlore.dev>
References: <487394@nixpkgs.nixlore.dev> <487394.patch.f454b9f0fb32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487394#discussion_r2777938067
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scenedetect/default.nix b/pkgs/development/python-modules/scenedetect/default.nix
> @@ -22,16 +22,20 @@ let
> [...]
> +    hash = "sha256-bLR04wn4O23fHC12ZvWwDI7gLGvMhm+YnBOy4zYMPSM=";
>    };
>  
> +  pythonRelaxDeps = [ "click" ];
> +
>    build-system = [ setuptools ];
>  
>    dependencies = [

```suggestion

  build-system = [ setuptools ];

  pythonRelaxDeps = [
    "click"
  ];
  dependencies = [
```
