From: "ritishDas" <ritishDas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added-astm
Date: Sun, 16 Nov 2025 07:14:48 +0000
Message-ID: <462139.rc2531558066@nixpkgs.nixlore.dev>
In-Reply-To: <462139.rc2531369263@nixpkgs.nixlore.dev>
References: <462139@nixpkgs.nixlore.dev> <462139.rc2531369263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462139#discussion_r2531558066
X-GitHub-Login: ritishDas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astm/package.nix b/pkgs/by-name/as/astm/package.nix
> @@ -0,0 +1,43 @@
> +{ stdenv
> +, gcc
> +, lib
> +, nlohmann_json
> +, fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {

noted
