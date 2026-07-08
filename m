From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/image/repart: add option for passing env
Date: Wed, 08 Jul 2026 06:01:54 +0000
Message-ID: <538774.rc3541571145@nixpkgs.nixlore.dev>
In-Reply-To: <538774.patch.4c8e1014884c@nixpkgs.nixlore.dev>
References: <538774@nixpkgs.nixlore.dev> <538774.patch.4c8e1014884c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538774#discussion_r3541571145
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -311,6 +311,13 @@ in
>        '';
>      };
>  
> +    env = lib.mkOption {
> +      type = lib.types.attrs;
> +      default = { };

Can we add an `example` field for how to use it? The one in the PR body is fine. Right now from the description it is not very clear the purpose of this new option.
