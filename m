From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.crowdanki: init at 0.9.6
Date: Fri, 09 Oct 2026 18:52:50 +0000
Message-ID: <567116.rc4233521290@nixpkgs.nixlore.dev>
In-Reply-To: <567116.patch.55e8f55a0cee@nixpkgs.nixlore.dev>
References: <567116@nixpkgs.nixlore.dev> <567116.patch.55e8f55a0cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567116#discussion_r4233521290
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/crowdanki/default.nix b/pkgs/by-name/an/anki/addons/crowdanki/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  sourceRoot = "${finalAttrs.src.name}/crowd_anki";
> +
> +  preInstall = "ln -s ${pythonEnv}/${anki.python.sitePackages} dist";
> +
> +  patches = [ ./0001-Default-snapshot_path-to-XDG_DATA_HOME-crowdanki.patch ];
> +
> +  meta = {
> +    description = "Plugin for Anki SRS designed to facilitate cooperation on creation of notes and decks.";

The description [should be short and have no period at the end](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes). Maybe something like "Facilitate cooperation on creation of Anki notes and decks" would be better.
