From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: Add option to setup extra domains
Date: Tue, 06 Oct 2026 11:23:25 +0000
Message-ID: <557182.rc4194653251@nixpkgs.nixlore.dev>
In-Reply-To: <557182.patch.e6036eb1a08c@nixpkgs.nixlore.dev>
References: <557182@nixpkgs.nixlore.dev> <557182.patch.e6036eb1a08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557182#discussion_r4194653251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -375,6 +375,21 @@ in
>        description = "Domain under which paperless will be available.";
>      };
>  
> +    extraDomains = lib.mkOption {

I really do not want this option, as it is something I expect less than 1 % of people would be interested in.
