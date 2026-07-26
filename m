From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minimal-bootstrap: Add supporting packages for gcc-ng refactor
Date: Sun, 26 Jul 2026 06:49:24 +0000
Message-ID: <532616.rc3651950583@nixpkgs.nixlore.dev>
In-Reply-To: <532616.patch.ab3dec4efda1@nixpkgs.nixlore.dev>
References: <532616@nixpkgs.nixlore.dev> <532616.patch.ab3dec4efda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532616#discussion_r3651950583
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/mpfr.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/mpfr.nix
> @@ -0,0 +1,72 @@
> [...]
> +    meta = {
> +      description = "GNU Compiler Collection, version ${version}";
> +      homepage = "https://gcc.gnu.org";
> +      license = lib.licenses.gpl3Plus;
> +      teams = [ lib.teams.minimal-bootstrap ];
> +      platforms = lib.platforms.unix;
> +      mainProgram = "gcc";
> +    };

And here for mpfr
