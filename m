From: "Seudonym" <Seudonym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Fri, 12 Jun 2026 11:54:01 +0000
Message-ID: <529449.rc3403139888@nixpkgs.nixlore.dev>
In-Reply-To: <529449.rc3403135910@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev> <529449.rc3403135910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#discussion_r3403139888
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -1050,4 +1050,8 @@ in
>        };
>      };
>    };
> +
> +  meta.maintainers = with lib.maintainers; [
> +    doronbehar

yep sure, add me
