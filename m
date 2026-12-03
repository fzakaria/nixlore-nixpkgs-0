From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u2c: init at 2.25-unstable-2026-10-05
Date: Thu, 03 Dec 2026 19:52:26 +0000
Message-ID: <595419.rc4790555747@nixpkgs.nixlore.dev>
In-Reply-To: <595419.patch.d5a5eb988480@nixpkgs.nixlore.dev>
References: <595419@nixpkgs.nixlore.dev> <595419.patch.d5a5eb988480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595419#discussion_r4790555747
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u2/u2c/package.nix b/pkgs/by-name/u2/u2c/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm755 $src/bin/u2c.py $out/bin/u2c
> +  '';
> +
> +  fixupPhase = ''
> +    patchShebangs $out/bin/u2c
> +  '';

I think this already happens by default because of the patchshebangs autohook.
