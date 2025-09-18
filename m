From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfuck: init at 0.1
Date: Thu, 18 Sep 2025 17:21:35 +0000
Message-ID: <444032.rc2360404109@nixpkgs.nixlore.dev>
In-Reply-To: <444032.rc2360049873@nixpkgs.nixlore.dev>
References: <444032@nixpkgs.nixlore.dev> <444032.rc2360049873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444032#discussion_r2360404109
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfuck/package.nix b/pkgs/by-name/el/elfuck/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation {
> +  pname = "elfuck";
> +  version = "0.1";

I found a version here https://github.com/timhsutw/elfuck/blob/master/include/elfuck.h#L5
