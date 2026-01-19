From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: add meilisearch support
Date: Mon, 19 Jan 2026 11:00:19 +0000
Message-ID: <481465.rc2704269839@nixpkgs.nixlore.dev>
In-Reply-To: <481465.rc2704170877@nixpkgs.nixlore.dev>
References: <481465@nixpkgs.nixlore.dev> <481465.rc2704170877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481465#discussion_r2704269839
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -155,6 +156,21 @@ in
> [...]
>      enableLocalDB = lib.mkEnableOption "a local mongodb instance";
> +
> +    meilisearch = lib.mkOption {
> +      type = lib.types.submodule {
> +        options = {
> +          enable = lib.mkEnableOption ''
> +            and configure Meilisearch locally for Librechat.
> +            You will manually need to set `services.meilisearch.masterKeyFile`.

Yes, it sounds more readable, and i forgot it puts a trailing period there, thanks!
