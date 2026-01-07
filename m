From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.cut: init at 2.2.0-unstable-2023-11-21
Date: Wed, 07 Jan 2026 14:00:52 +0000
Message-ID: <477579.rc2668580063@nixpkgs.nixlore.dev>
In-Reply-To: <477579.rc2668369169@nixpkgs.nixlore.dev>
References: <477579@nixpkgs.nixlore.dev> <477579.rc2668369169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477579#discussion_r2668580063
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv/scripts/cut.nix b/pkgs/by-name/mp/mpv/scripts/cut.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "mpv-cut";
> +  version = "2.2.0-unstable-2023-11-21";

While the repo doesn't use git tags, some commit messages are tagged with a version, and the latest is 2.2.0 (https://github.com/familyfriendlymikey/mpv-cut/commit/5fdf2851ead158309b870e452013fe5ca04fb011).
