From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 14 Dec 2025 12:53:17 +0000
Message-ID: <468537.rc2617050854@nixpkgs.nixlore.dev>
In-Reply-To: <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2617050854
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +        --subst-var-by usedby_to "${unpacked}/opt/smfp-common/scanner/.usedby/" \
> +        --subst-var-by oem_to "${unpacked}/noarch/oem.conf" \
> +        --subst-var-by sane_d_to "${unpacked}/etc/sane.d" \
> +        --subst-var-by opt_to "${unpacked}/opt"
> +    '';
> +
> +    buildPhase = ''
> +

Empty line can probably be removed.
