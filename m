From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instagram-cli: init at 1.4.0
Date: Thu, 01 Jan 2026 05:19:38 +0000
Message-ID: <475508.rc2656096421@nixpkgs.nixlore.dev>
In-Reply-To: <475508.patch.ff418b8d3ae5@nixpkgs.nixlore.dev>
References: <475508@nixpkgs.nixlore.dev> <475508.patch.ff418b8d3ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475508#discussion_r2656096421
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instagram-cli/package.nix b/pkgs/by-name/in/instagram-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +let
> +  ghTag = "ts-v1.4.0";
> +  ghHash = "sha256-fX4B6osknyyr0a3IadCIdQPR/iL4vbe8iUC/cOtrCVs=";
> +  npmHash = "sha256-62jtyccDlvqp6OZP0DcmuPBv82xZms1u/m2SEedcHEg=";
> +in
> +buildNpmPackage {
> +  pname = "instagram-cli";
> +  version = ghTag;

It must start with a digit. 
https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
