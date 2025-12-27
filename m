From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-mpd-cli: enable sandbox feature on Linux
Date: Sat, 27 Dec 2025 20:56:37 +0000
Message-ID: <474608.rc2649321924@nixpkgs.nixlore.dev>
In-Reply-To: <474608.patch.d198c904b973@nixpkgs.nixlore.dev>
References: <474608@nixpkgs.nixlore.dev> <474608.patch.d198c904b973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474608#discussion_r2649321924
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix

attribute `stdenvNoCC` is not used, might as well remove it

Edit: or replace it with `stdenv` (see comment below)
