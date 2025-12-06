From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: init at 1.0.29.0, nixos/immichframe: init module
Date: Sat, 06 Dec 2025 21:49:52 +0000
Message-ID: <463563.rc2595570976@nixpkgs.nixlore.dev>
In-Reply-To: <463563.rc2595556920@nixpkgs.nixlore.dev>
References: <463563@nixpkgs.nixlore.dev> <463563.rc2595556920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463563#discussion_r2595570976
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immichframe.nix b/nixos/modules/services/web-apps/immichframe.nix
> @@ -0,0 +1,137 @@
> [...]
> +                      Warning: it will be world-readable in /nix/store.
> +                      Consider using {option}`ApiKeyFile` instead.
> +
> +                      See
> +                      <https://immichframe.online/docs/getting-started/configuration#api-key-permissions>
> +                      for details on what permissions this key needs.
> +                    '';
> +                  };

It's a freeform type so this gets rendered out to the config.
