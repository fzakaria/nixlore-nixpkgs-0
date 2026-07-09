From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fire-cli: init at 0.1.2
Date: Thu, 09 Jul 2026 14:21:18 +0000
Message-ID: <509016.rc3552341201@nixpkgs.nixlore.dev>
In-Reply-To: <509016.patch.feac7a4cdb36@nixpkgs.nixlore.dev>
References: <509016@nixpkgs.nixlore.dev> <509016.patch.feac7a4cdb36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509016#discussion_r3552341201
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fire-cli/package.nix b/pkgs/by-name/fi/fire-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +
> +  pname = "fire-cli";
> +  version = "0.1.2";

Should be updated to 0.1.3, then you can remove Cargo.lock here.
