From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abra: init at 0.11.0-beta
Date: Sat, 03 Jan 2026 04:32:44 +0000
Message-ID: <441439.rc2658710233@nixpkgs.nixlore.dev>
In-Reply-To: <441439.patch.5e5fd6f4bc9c@nixpkgs.nixlore.dev>
References: <441439@nixpkgs.nixlore.dev> <441439.patch.5e5fd6f4bc9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441439#discussion_r2658710233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abra/package.nix b/pkgs/by-name/ab/abra/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  writeScript,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "abra";
> +  version = "0.11.0-beta";
> +
> +  src = fetchgit {

Please use fetchFromGitea
