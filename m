From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.auto-sync: init at version 1.1.2-unstable-2023-11-20
Date: Sun, 01 Feb 2026 00:47:02 +0000
Message-ID: <483786.rc2750296642@nixpkgs.nixlore.dev>
In-Reply-To: <483786.rc2750167262@nixpkgs.nixlore.dev>
References: <483786@nixpkgs.nixlore.dev> <483786.rc2750167262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483786#discussion_r2750296642
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/auto-sync/default.nix b/pkgs/by-name/an/anki/addons/auto-sync/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +anki-utils.buildAnkiAddon (finalAttrs: {
> +  pname = "auto-sync";
> +  version = "1.1.2";
> +  src = fetchFromGitHub {
> +    owner = "Robin-Haupt-1";
> +    repo = "Auto-Sync-Anki-Addon";
> +    tag = finalAttrs.version;

Just fixed this; can you check if I got the version right?
