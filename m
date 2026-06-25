From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcl2690dwlpr: init at 4.0.0-1
Date: Thu, 25 Jun 2026 05:22:58 +0000
Message-ID: <529049.rc3472064450@nixpkgs.nixlore.dev>
In-Reply-To: <529049.rc3468932437@nixpkgs.nixlore.dev>
References: <529049@nixpkgs.nixlore.dev> <529049.rc3468932437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529049#discussion_r3472064450
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcl2690dwlpr/package.nix b/pkgs/by-name/mf/mfcl2690dwlpr/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  installPhase = ''
> +    dpkg-deb -x $src $out
> +
> +    dir=$out/opt/brother/Printers/MFCL2690DW
> +    filter=$dir/lpd/lpdfilter
> +
> +    substituteInPlace $filter \
> +      --replace-fail '/usr/bin/perl' '${perl}/bin/perl' \

This has been implemented
