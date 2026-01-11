From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: refactor python 3 packages
Date: Sun, 11 Jan 2026 15:37:02 +0000
Message-ID: <479056.rc2679748496@nixpkgs.nixlore.dev>
In-Reply-To: <479056.patch.2368fb78b1b0@nixpkgs.nixlore.dev>
References: <479056@nixpkgs.nixlore.dev> <479056.patch.2368fb78b1b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479056#discussion_r2679748496
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcat/package.nix b/pkgs/by-name/xc/xcat/package.nix
> @@ -1,27 +1,28 @@
>  {
>    lib,
>    fetchFromGitHub,
> +  python3Packages,
>    python3,

The `python3` parameter is now unused since all references have been changed to `python3Packages`. Consider removing it from the function parameters.
