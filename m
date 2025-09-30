From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: Add option `wrapper`
Date: Tue, 30 Sep 2025 19:28:01 +0000
Message-ID: <447400.rc2392622627@nixpkgs.nixlore.dev>
In-Reply-To: <447400.patch.ecb103a306a2@nixpkgs.nixlore.dev>
References: <447400@nixpkgs.nixlore.dev> <447400.patch.ecb103a306a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447400#discussion_r2392622627
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -488,6 +489,15 @@ in
>                default = "root";
>              };
>  
> +            wrapper = lib.mkOption {
> +              type = lib.types.nullOr lib.types.str;

nit:
```suggestion
              type = with lib.types; nullOr str;
```
