From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_fde_boot_pw: init at 0.1
Date: Mon, 19 Jan 2026 12:23:15 +0000
Message-ID: <481342.rc2704552873@nixpkgs.nixlore.dev>
In-Reply-To: <481342.patch.7317f53279c6@nixpkgs.nixlore.dev>
References: <481342@nixpkgs.nixlore.dev> <481342.patch.7317f53279c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481342#discussion_r2704552873
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_fde_boot_pw/package.nix b/pkgs/by-name/pa/pam_fde_boot_pw/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  meson,
> +  ninja,
> +  pkg-config,
> +  pam,
> +  keyutils,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Is `(finalAttrs:  )` needed here since it's never referenced anywhere?
