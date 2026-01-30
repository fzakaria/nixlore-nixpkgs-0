From: "Tukankamon" <Tukankamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: 1.8.2 -> 1.9.0
Date: Fri, 30 Jan 2026 20:57:01 +0000
Message-ID: <483412.rc2747961699@nixpkgs.nixlore.dev>
In-Reply-To: <483412.rc2747394417@nixpkgs.nixlore.dev>
References: <483412@nixpkgs.nixlore.dev> <483412.rc2747394417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483412#discussion_r2747961699
X-GitHub-Login: Tukankamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
> @@ -13,33 +12,28 @@
> [...]
> +  installPhase = ''
> +    make install-man MANDIR=$man/share/man
> +    make install-bin PREFIX=$out
> +    mkdir -p $out/etc/default
> +    cp earlyoom.default $out/etc/default/earlyoom
> +    mkdir -p $out/lib/systemd/system
> +    cp earlyoom.service $out/lib/systemd/system/
> +  '';

Seems good!
