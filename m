From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Thu, 18 Jun 2026 23:21:29 +0000
Message-ID: <531887.rc3439435581@nixpkgs.nixlore.dev>
In-Reply-To: <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3439435581
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2056,6 +2056,7 @@ mapAliases {
>    src = throw "The \"src\" package has been renamed to \"simple-revision-control\". If you encounter this error and did not intend to use that package you may have a falsely constructed overlay."; # Added 2025-11-19
>    ssm-agent = throw "'ssm-agent' has been renamed to/replaced by 'amazon-ssm-agent'"; # Converted to throw 2025-10-27
>    stacer = throw "'stacer' has been removed because it was abandoned upstream and relied upon vulnerable software"; # Added 2025-11-08
> +  stalwart = warnAlias "`stalwart` is currently pinned to `0.15.5`. If you wish to use `0.16.x`, then use `stalwart_0_16`. It is NOT compatible with `services.stalwart` at this time" stalwart_0_15;

Minor nit: "It" here is ambiguous because of a dot before, I would clarify it as stalwart 0.16
