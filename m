From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otio: init at 0.17.0
Date: Tue, 22 Jul 2025 10:18:29 +0000
Message-ID: <427412.rc2222043271@nixpkgs.nixlore.dev>
In-Reply-To: <427412.patch.24e9218ae92f@nixpkgs.nixlore.dev>
References: <427412@nixpkgs.nixlore.dev> <427412.patch.24e9218ae92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427412#discussion_r2222043271
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otio/package.nix b/pkgs/by-name/ot/otio/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  stdenv,
> +  cmake,
> +  fetchFromGitHub,
> +  lib,
> +  python3,
> +  imath,
> +  rapidjson,

Fix order please: `lib` should be at the top for example.
