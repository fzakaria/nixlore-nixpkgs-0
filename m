From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zammad: add gpg option
Date: Sat, 11 Apr 2026 01:39:30 +0000
Message-ID: <478033.rc3067350552@nixpkgs.nixlore.dev>
In-Reply-To: <478033.patch.5168b4fe7617@nixpkgs.nixlore.dev>
References: <478033@nixpkgs.nixlore.dev> <478033.patch.5168b4fe7617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478033#discussion_r3067350552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -183,6 +183,12 @@ in
>          };
>        };
>  
> +      gpg = lib.mkOption {
> +        type = lib.types.bool;

Should this be an option even?
