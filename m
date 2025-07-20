From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: specify path to utmp helper
Date: Sun, 20 Jul 2025 10:57:12 +0000
Message-ID: <426058.rc2217763038@nixpkgs.nixlore.dev>
In-Reply-To: <426058.rc2217700599@nixpkgs.nixlore.dev>
References: <426058@nixpkgs.nixlore.dev> <426058.rc2217700599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426058#discussion_r2217763038
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
> @@ -24,6 +24,7 @@
>    # for clang stdenv check
>    foot,
>    llvmPackages,
> +  utempterPath ? "/run/wrappers/bin/utempter",

It does no harm to be overridable, and given the fact that it makes no sense on non-nixos, some people may expect it to be changeable.
