From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: specify path to utmp helper
Date: Sun, 20 Jul 2025 13:55:48 +0000
Message-ID: <426058.rc2217825004@nixpkgs.nixlore.dev>
In-Reply-To: <426058.rc2217700599@nixpkgs.nixlore.dev>
References: <426058@nixpkgs.nixlore.dev> <426058.rc2217700599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426058#discussion_r2217825004
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
> @@ -24,6 +24,7 @@
>    # for clang stdenv check
>    foot,
>    llvmPackages,
> +  utempterPath ? "/run/wrappers/bin/utempter",

> that it makes no sense on non-nixos

foot supports utmp also on BSD, for example.
