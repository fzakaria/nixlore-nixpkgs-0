From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Document possible choices for `nix.package`
Date: Tue, 03 Nov 2026 11:35:04 +0000
Message-ID: <580911.rc4454118046@nixpkgs.nixlore.dev>
In-Reply-To: <580911.patch.ff16d9db8e7a@nixpkgs.nixlore.dev>
References: <580911@nixpkgs.nixlore.dev> <580911.patch.ff16d9db8e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580911#discussion_r4454118046
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -168,8 +168,15 @@ in
>          default = pkgs.nix;
>          defaultText = lib.literalExpression "pkgs.nix";
>          description = ''
> -          This option specifies the Nix package instance to use throughout the system.
> +          This option specifies the Nix package to use throughout the system.
> +          It can be used to set a specific version or alternative implementation.
>          '';
> +        example = [

I guess our documentation interface only allows for a single value example.
We should think about adding "examples" to show multiple options

created an issue for this (https://github.com/NixOS/nixpkgs/issues/582647). I think its okay, lets see if people understand it.
