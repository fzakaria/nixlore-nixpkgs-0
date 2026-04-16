From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-freeze: rename from hyprfreeze; 1.2.0 -> 2.0.2
Date: Thu, 16 Apr 2026 23:32:07 +0000
Message-ID: <508697.rc3096980774@nixpkgs.nixlore.dev>
In-Reply-To: <508697.patch.35338c5cbbe1@nixpkgs.nixlore.dev>
References: <508697@nixpkgs.nixlore.dev> <508697.patch.35338c5cbbe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508697#discussion_r3096980774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -922,6 +922,7 @@ mapAliases {
>    http-prompt = throw "'http-prompt' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-26
>    hydra_unstable = throw "'hydra_unstable' has been renamed to/replaced by 'hydra'"; # Converted to throw 2025-10-27
>    hydraAntLogger = warnAlias "'hydraAntLogger' has been renamed to 'hydra-ant-logger'" hydra-ant-logger; # Added 2026-02-08
> +  hyprfreeze = throw "hyprfreeze has been renamed to wl-freeze, please update your configuration to use the new name"; # Added 2026-04-10

```suggestion
  hyprfreeze = warnAlias "hyprfreeze has been renamed to wl-freeze, please update your configuration to use the new name" wl-frezee; # Added 2026-04-10
```
