From: "Panakotta00" <Panakotta00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicq: init at 1.9.7.3
Date: Mon, 19 Jan 2026 15:52:08 +0000
Message-ID: <479203.rc2705299357@nixpkgs.nixlore.dev>
In-Reply-To: <479203.rc2697196890@nixpkgs.nixlore.dev>
References: <479203@nixpkgs.nixlore.dev> <479203.rc2697196890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479203#discussion_r2705299357
X-GitHub-Login: Panakotta00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magicq/package.nix b/pkgs/by-name/ma/magicq/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +stdenv.mkDerivation (
> +  finalAttrs:
> +  let
> +    src_version = builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
> +  in
> +  {
> +    pname = "magicq";
> +    version = "1.9.7.3";

Should be done now. If I've understood finalAttrs pattern correctly.
Thx for your help and quick responses!
