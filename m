From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftmusic: init at 1.7.0
Date: Fri, 04 Dec 2026 19:25:14 +0000
Message-ID: <588092.rc4804806760@nixpkgs.nixlore.dev>
In-Reply-To: <588092.patch.c001d95e26aa@nixpkgs.nixlore.dev>
References: <588092@nixpkgs.nixlore.dev> <588092.patch.c001d95e26aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588092#discussion_r4804806760
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/driftmusic/package.nix b/pkgs/by-name/dr/driftmusic/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  makeWrapper,

failing because of this, change that in the same way
