From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.uix: init
Date: Mon, 02 Nov 2026 09:04:00 +0000
Message-ID: <577766.rc4440519199@nixpkgs.nixlore.dev>
In-Reply-To: <577766.rc4402339038@nixpkgs.nixlore.dev>
References: <577766@nixpkgs.nixlore.dev> <577766.rc4402339038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577766#discussion_r4440519199
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6996,6 +6996,9 @@ with pkgs;
>          inherit callPackage;
>          directory = ../servers/home-assistant/custom-lovelace-modules;
>        }
> +      // lib.optionalAttrs config.allowAliases {
> +        card-mod = throw "home-assistant-custom-lovelace-modules.card-mod has been removed in favor of its successor UIX. Remove it from `services.home-assistant.customLovelaceModules` and add `home-assistant-custom-components.uix` to `services.home-assistant.customComponents` instead; existing `card_mod:` configuration keeps working."; # Added 2026-10-23
> +      }

done
