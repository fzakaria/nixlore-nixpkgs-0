From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: 1.22.3 -> 1.23.0
Date: Thu, 17 Jul 2025 09:57:20 +0000
Message-ID: <425722.rc2212900756@nixpkgs.nixlore.dev>
In-Reply-To: <425722.patch.64a61f135554@nixpkgs.nixlore.dev>
References: <425722@nixpkgs.nixlore.dev> <425722.patch.64a61f135554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425722#discussion_r2212900756
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
> @@ -24,10 +24,11 @@
>    # for clang stdenv check
>    foot,
>    llvmPackages,
> +  utempterPath ? "/run/wrappers/bin/utempter"

Please propose the utmp change in a separate PR. It's unrelated to the update.
