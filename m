From: "Kladki" <Kladki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emoji-runner: init at 3.0.5
Date: Tue, 13 Jan 2026 21:31:40 +0000
Message-ID: <479812.rc2688189503@nixpkgs.nixlore.dev>
In-Reply-To: <479812.rc2688113475@nixpkgs.nixlore.dev>
References: <479812@nixpkgs.nixlore.dev> <479812.rc2688113475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479812#discussion_r2688189503
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emoji-runner/package.nix b/pkgs/by-name/em/emoji-runner/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +  kdePackages,
> +  nix-update-script,
> +}:
> +stdenv.mkDerivation rec {

I will admit, I just ported the `jetbrains-runner` package to make this, but thanks, I'll keep that in mind for next time :D
