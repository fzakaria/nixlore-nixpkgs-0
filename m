From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.auto-sync: init at version 1.1.2-unstable-2023-11-20
Date: Sat, 31 Jan 2026 23:19:31 +0000
Message-ID: <483786.rc2750167262@nixpkgs.nixlore.dev>
In-Reply-To: <483786.patch.5408d06232e3@nixpkgs.nixlore.dev>
References: <483786@nixpkgs.nixlore.dev> <483786.patch.5408d06232e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483786#discussion_r2750167262
X-GitHub-Login: JuneStepp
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

The latest commit is needed for this add-on to work. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning for how to do the version, when a commit instead of tag is being used.
