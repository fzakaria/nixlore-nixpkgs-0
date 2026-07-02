From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastmri: cleanup, add missing test dependency
Date: Thu, 02 Jul 2026 08:27:29 +0000
Message-ID: <537715.rc3511556531@nixpkgs.nixlore.dev>
In-Reply-To: <537715.rc3511519565@nixpkgs.nixlore.dev>
References: <537715@nixpkgs.nixlore.dev> <537715.rc3511519565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537715#discussion_r3511556531
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmri/default.nix b/pkgs/development/python-modules/fastmri/default.nix
> @@ -65,7 +67,10 @@ buildPythonPackage (finalAttrs: {
>      pandas
>    ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    requests

Right now, it's getting it by (lucky) propagation.
