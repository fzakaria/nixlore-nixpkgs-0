From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbase: init at 0.1-unstable-2025-09-19
Date: Wed, 08 Oct 2025 08:23:42 +0000
Message-ID: <445891.rc2413012917@nixpkgs.nixlore.dev>
In-Reply-To: <445891.rc2412745944@nixpkgs.nixlore.dev>
References: <445891@nixpkgs.nixlore.dev> <445891.rc2412745944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445891#discussion_r2413012917
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbase/package.nix b/pkgs/by-name/sb/sbase/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    #define st_ctim st_ctimespec
> +
> +    extern int chroot(const char *);
> +    #endif
> +    EOF
> +  '';
> +
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin [

Why? I don't really understand the difference.
