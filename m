From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Wed, 10 Jun 2026 16:50:23 +0000
Message-ID: <529920.rc3390014421@nixpkgs.nixlore.dev>
In-Reply-To: <529920.rc3383177106@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.rc3383177106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3390014421
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,74 @@
> [...]
> +  extendDrvArgs =
> +    finalAttrs:
> +    {
> +      nativeInstallCheckInputs ? [ ],
> +      subPackages ? [ "." ],
> +      apiVersion ? "x5.0",
> +      ...
> +    }@prevAttrs:

Updated
