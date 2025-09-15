From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.05] nixos/immich: add support for VectorChord
Date: Mon, 15 Sep 2025 12:31:23 +0000
Message-ID: <443145.rc2348848280@nixpkgs.nixlore.dev>
In-Reply-To: <443145.patch.9e3a0154d32b@nixpkgs.nixlore.dev>
References: <443145@nixpkgs.nixlore.dev> <443145.patch.9e3a0154d32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443145#discussion_r2348848280
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -182,6 +182,17 @@ in
>          // {
>            default = true;
>          };
> +      enableVectorChord =
> +        mkEnableOption "the new VectorChord extension for full-text search in Postgres"
> +        // {
> +          default = true;

Should this be enabled by default?
