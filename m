From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acxi: init at 3.6.03
Date: Sat, 12 Sep 2026 14:19:10 +0000
Message-ID: <562553.rc3996457279@nixpkgs.nixlore.dev>
In-Reply-To: <562553.patch.9bc799d9053e@nixpkgs.nixlore.dev>
References: <562553@nixpkgs.nixlore.dev> <562553.patch.9bc799d9053e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562553#discussion_r3996457279
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acxi/package.nix b/pkgs/by-name/ac/acxi/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  buildInputs = [
> +    perl
> +  ];
> +
> +  installPhase = ''
> +    install -Dm755 acxi $out/bin/acxi

We could probably use installBin and installMan from installShellFiles
