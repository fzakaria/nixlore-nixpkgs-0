From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] man-db: adopt, use new GitLab repo, cleanup
Date: Sun, 18 Jan 2026 20:53:20 +0000
Message-ID: <479130.rc2702717377@nixpkgs.nixlore.dev>
In-Reply-To: <479130.patch.fd202dc55bea@nixpkgs.nixlore.dev>
References: <479130@nixpkgs.nixlore.dev> <479130.patch.fd202dc55bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479130#discussion_r2702717377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
> @@ -37,7 +47,12 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>    nativeBuildInputs = [
> +    autoconf

Would autoreconfHook here a good choise?
