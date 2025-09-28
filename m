From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 18:18:28 +0000
Message-ID: <446307.rc2386256173@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2386247716@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2386247716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2386256173
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -585,17 +562,17 @@ in
>            lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.appSecRules
>          }"
>        ]
> -      ++ lib.optionals (cfg.settings.general.api.server.enable) [
> +      ++ lib.optionals (cfg.settings.general.api.server.online_client.credentials_path != null) [

Neat! Thank you for the suggestion. I'll apply them. https://tornaxo7.de/emojis/peepoAwesome.png
