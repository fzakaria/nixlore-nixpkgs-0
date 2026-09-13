From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acxi: init at 3.6.03
Date: Sun, 13 Sep 2026 08:35:09 +0000
Message-ID: <562553.rc3999227131@nixpkgs.nixlore.dev>
In-Reply-To: <562553.rc3996453912@nixpkgs.nixlore.dev>
References: <562553@nixpkgs.nixlore.dev> <562553.rc3996453912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562553#discussion_r3999227131
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acxi/package.nix b/pkgs/by-name/ac/acxi/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  buildInputs = [
> +    perl
> +  ];
> +
> +  installPhase = ''

Added pre and postInstall
