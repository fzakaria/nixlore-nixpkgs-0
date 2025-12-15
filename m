From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Mon, 15 Dec 2025 08:42:08 +0000
Message-ID: <470684.rc2618487614@nixpkgs.nixlore.dev>
In-Reply-To: <470684.patch.a868c5fdc775@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.patch.a868c5fdc775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r2618487614
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rtl-wmbus";
> +  version = "d2be82c";
> +
> +  # fetchFromGitHub does not support leaveDotGit

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub:
> fetchFromGitHub will automatically switch to using fetchgit in any of these cases:
> - leaveDotGit, ... are set to true

Also I don't think we really need to bother fetching revision from git when we can just specify that directly in package.nix.
