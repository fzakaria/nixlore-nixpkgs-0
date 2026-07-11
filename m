From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Sat, 11 Jul 2026 20:51:21 +0000
Message-ID: <538524.rc3565012154@nixpkgs.nixlore.dev>
In-Reply-To: <538524.patch.9728181b3a6f@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.patch.9728181b3a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3565012154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nanobot.nix b/nixos/modules/services/misc/nanobot.nix
> @@ -0,0 +1,156 @@
> [...]
> +  # Always /var/lib/<name> so systemd's StateDirectory owns the directory.
> +  stateDir = "/var/lib/${cfg.stateDirectoryName}";
> +
> +  jsonFormat = pkgs.formats.json { };
> +
> +  # Declarative config.json assembled from the module options. The admin can
> +  # extend `services.nanobot.settings` for providers, channels, model presets,
> +  # and everything else nanobot's config supports.

```suggestion
```
