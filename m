From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastmri: cleanup, add missing test dependency
Date: Thu, 02 Jul 2026 08:20:49 +0000
Message-ID: <537715.rc3511519565@nixpkgs.nixlore.dev>
In-Reply-To: <537715.patch.df9b11b953eb@nixpkgs.nixlore.dev>
References: <537715@nixpkgs.nixlore.dev> <537715.patch.df9b11b953eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537715#discussion_r3511519565
X-GitHub-Login: kirillrdy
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

@GaetanLepage is requests needed for https://github.com/NixOS/nixpkgs/pull/536976

not needed on master
