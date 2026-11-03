From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Tue, 03 Nov 2026 11:17:02 +0000
Message-ID: <560397.rc4453943264@nixpkgs.nixlore.dev>
In-Reply-To: <560397.rc4437854369@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.rc4437854369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r4453943264
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -81,12 +133,53 @@ in
> [...]
> +              };
> +
> +              authMode = mkOption {
> +                type = types.enum [
> +                  "none"
> +                  "basic_auth"
> +                  "simple_login"
> +                  "ui_auth"

Indeed! It is now fixed
