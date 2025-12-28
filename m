From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshutdown: init at 0-unstable-2026-01-11
Date: Sun, 28 Dec 2025 07:55:02 +0000
Message-ID: <471442.rc2649544377@nixpkgs.nixlore.dev>
In-Reply-To: <471442.rc2649393722@nixpkgs.nixlore.dev>
References: <471442@nixpkgs.nixlore.dev> <471442.rc2649393722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471442#discussion_r2649544377
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    description = "A graceful shutdown utility for Hyprland";
> +    homepage = "https://github.com/hyprwm/hyprshutdown";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [
> +      mithicspirit
> +    ];
> +    teams = [ lib.teams.hyprland ];
> +    mainProgram = "hyprshutdown";

Makes sense. You can mark this as resolved.
