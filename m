From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 16:19:16 +0000
Message-ID: <456521.rc3805932671@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.baabd9c99291@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.baabd9c99291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3805932671
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/pterodactyl-wings/package.nix b/pkgs/by-name/pt/pterodactyl-wings/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = {
> +    description = "Server control plane for Pterodactyl Panel";
> +    homepage = "https://pterodactyl.io";
> +    changelog = "https://github.com/pterodactyl/wings/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ padowyt2 ];
> +    mainProgram = "wings";
> +    platforms = lib.platforms.linux;

https://pterodactyl.io/wings/1.0/installing.html#supported-systems

LGTM
