From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prideflag: init at 0-unstable-2022-08-10
Date: Fri, 25 Sep 2026 12:07:27 +0000
Message-ID: <566770.rc4104318218@nixpkgs.nixlore.dev>
In-Reply-To: <566770.r5317409333@nixpkgs.nixlore.dev>
References: <566770@nixpkgs.nixlore.dev> <566770.r5317409333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566770#discussion_r4104318218
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prideflags/package.nix b/pkgs/by-name/pr/prideflags/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  ...
> +}:
> +stdenv.mkDerivation {
> +  pname = "prideflags";
> +  version = "1.2";

the project doesn't have any tags for any versions, in such cases the version usually is set to `0-unstable-yyyy-mm-dd` with the date of the commit (update the PR title to that too once you fix that)
