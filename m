From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-exporter: init at 1.12.1
Date: Wed, 08 Oct 2025 07:50:15 +0000
Message-ID: <440033.rc2412913607@nixpkgs.nixlore.dev>
In-Reply-To: <440033.rc2387435667@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev> <440033.rc2387435667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033#discussion_r2412913607
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-exporter/package.nix b/pkgs/by-name/qb/qbittorrent-exporter/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGo125Module,
> +  nix-update-script,
> +}:
> +buildGo125Module rec {

Alright. The current master branch is at 1.25.1. Merging master should make it possible to use buildGoModule again.
