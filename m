From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Wed, 24 Jun 2026 06:22:58 +0000
Message-ID: <534821.rc3464966965@nixpkgs.nixlore.dev>
In-Reply-To: <534821.r4559580773@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.r4559580773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3464966965
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bezel.nix b/nixos/modules/programs/bezel.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.programs.bezel;
> +in
> +{
> +  options.programs.bezel = {


This program is run as a background service, so it should not be `programs.bezel`.
