From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lomiri.*: Fix CMake 4 compat
Date: Tue, 14 Oct 2025 19:23:13 +0000
Message-ID: <450821.rc2430196545@nixpkgs.nixlore.dev>
In-Reply-To: <450821.patch.fc714e340c9e@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev> <450821.patch.fc714e340c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821#discussion_r2430196545
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/trust-store/default.nix b/pkgs/desktops/lomiri/development/trust-store/default.nix
> @@ -56,6 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
>      # Fix compatibility with glog 0.7.x
>      # Remove when https://gitlab.com/ubports/development/core/trust-store/-/merge_requests/18 merged & in release
>      ./1001-treewide-Switch-to-glog-CMake-module.patch
> +
> +    # Fix compatibility with CMake 4
> +    # Remove when https://gitlab.com/ubports/development/core/trust-store/-/merge_requests/20 merged & in release
> +    ./1002-3rd_party-xdg-CMakeLists.txt-Bump-minimum-version-to.patch
> +    ./1003-CMakeLists.txt-Bump-minimum-version-to-3.10.patch

This was merged, we could fetch (or optionally bump to `-unstable`)
