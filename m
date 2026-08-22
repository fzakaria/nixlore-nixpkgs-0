From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Sat, 22 Aug 2026 15:00:16 +0000
Message-ID: <550771.rc3836305557@nixpkgs.nixlore.dev>
In-Reply-To: <550771.rc3743813023@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev> <550771.rc3743813023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#discussion_r3836305557
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -85,7 +101,31 @@ in
> [...]
> +        ProtectHostname = true;
> +        ProtectProc = "invisible";
> +
> +        RestrictAddressFamilies = [
> +          "AF_UNIX"
> +          "AF_INET"
> +          "AF_INET6"
> +        ];

Added :+1:
