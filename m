From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acxi: init at 3.6.03
Date: Sun, 13 Sep 2026 08:37:04 +0000
Message-ID: <562553.rc3999230476@nixpkgs.nixlore.dev>
In-Reply-To: <562553.rc3996457279@nixpkgs.nixlore.dev>
References: <562553@nixpkgs.nixlore.dev> <562553.rc3996457279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562553#discussion_r3999230476
X-GitHub-Login: fgaz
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

Indeed! I didn't know about that one. Done.

I wonder if we could build some kind of linter that looks for patterns like this one or `export HOME=/writable/path` and suggests appropriate hooks
