From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.anki-code-highlighter: init at 25.07.0
Date: Thu, 14 Aug 2025 19:37:45 +0000
Message-ID: <430278.rc2277558430@nixpkgs.nixlore.dev>
In-Reply-To: <430278.patch.706d29023023@nixpkgs.nixlore.dev>
References: <430278@nixpkgs.nixlore.dev> <430278.patch.706d29023023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430278#discussion_r2277558430
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/anki-code-highlighter/default.nix b/pkgs/games/anki/addons/anki-code-highlighter/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  lib,
> +  anki-utils,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +anki-utils.buildAnkiAddon (finalAttrs: {
> +  pname = "anki-code-highlighter";
> +  version = "25.07.0";

v25.0.8.1 is out now.
