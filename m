From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: specify path to utmp helper
Date: Sun, 20 Jul 2025 11:59:00 +0000
Message-ID: <426058.rc2217781754@nixpkgs.nixlore.dev>
In-Reply-To: <426058.rc2217700599@nixpkgs.nixlore.dev>
References: <426058@nixpkgs.nixlore.dev> <426058.rc2217700599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426058#discussion_r2217781754
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
> @@ -24,6 +24,7 @@
>    # for clang stdenv check
>    foot,
>    llvmPackages,
> +  utempterPath ? "/run/wrappers/bin/utempter",

A wrapper can do the same without requiring a full rebuild of the package.
