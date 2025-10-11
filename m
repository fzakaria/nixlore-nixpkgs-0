From: "Kaweees" <Kaweees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zenoh-plugin-dds: init at 1.4.0
Date: Sat, 11 Oct 2025 03:58:37 +0000
Message-ID: <450850.rc2422455174@nixpkgs.nixlore.dev>
In-Reply-To: <450850.rc2422442000@nixpkgs.nixlore.dev>
References: <450850@nixpkgs.nixlore.dev> <450850.rc2422442000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450850#discussion_r2422455174
X-GitHub-Login: Kaweees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh-plugin-dds/package.nix b/pkgs/by-name/ze/zenoh-plugin-dds/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +rustPlatform.buildRustPackage rec {

I ended up adding this, some other lines were changed to reflect implementing this
