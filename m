From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Thu, 25 Jun 2026 08:33:09 +0000
Message-ID: <534821.rc3472968014@nixpkgs.nixlore.dev>
In-Reply-To: <534821.rc3464966965@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.rc3464966965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3472968014
X-GitHub-Login: Diax170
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

Yes, please remove `programs.bezel` and install the package and udev rules under `services.bezel`. Possibly make udev rules optional [as I did in this old commit (updated link)](https://github.com/Diax170/bezel/compare/428d0abcaecbc0ee35ee852e03ec671b517ca43d...dff61357f1deb3d85ea6af2655cd4e733512f5d7)
