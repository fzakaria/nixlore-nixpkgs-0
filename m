From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.fsrs4anki-helper: init at 24.06.3-unstable-2025-01-28
Date: Wed, 11 Feb 2026 16:24:16 +0000
Message-ID: <458360.rc2794224338@nixpkgs.nixlore.dev>
In-Reply-To: <458360.patch.c4ceca2a72f5@nixpkgs.nixlore.dev>
References: <458360@nixpkgs.nixlore.dev> <458360.patch.c4ceca2a72f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458360#discussion_r2794224338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix b/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "24.06.3-unstable-2025-01-28";
> +
> +  src = fetchFromGitHub {
> +    owner = "open-spaced-repetition";
> +    repo = "fsrs4anki-helper";
> +    rev = "8934a5d53caa68bf688e6b0964c36fb5a87970c0";
> +    hash = "sha256-Yoj4pqO0DgQZ8v7KrnEs/OrdUr/AdbV6SXB3dpbg55M=";
> +    fetchSubmodules = true;

Can we devendor python313Packages.python-i18n?
