From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: Fix build with CMake 4
Date: Thu, 09 Oct 2025 06:33:31 +0000
Message-ID: <449861.rc2415705717@nixpkgs.nixlore.dev>
In-Reply-To: <449861.rc2415650373@nixpkgs.nixlore.dev>
References: <449861@nixpkgs.nixlore.dev> <449861.rc2415650373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449861#discussion_r2415705717
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
> @@ -20,6 +21,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-jhdgfCWbkF+jD/iXsJ+fYKOtPymxcC46Q4w0aqpvcek=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "Bump-CMake-minimum-version-to-3.10";
> +      url = "https://gitlab.com/interception/linux/tools/-/commit/110c9b39b54eae9acd16fa6d64539ce9886b5684.patch";

Ooops, I just noticed that the URL is on *GitLab*, not GitHub, hence the `?full_index=1` has no effect.
Sorry!
