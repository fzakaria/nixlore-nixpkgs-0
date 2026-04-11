From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Sat, 11 Apr 2026 22:10:32 +0000
Message-ID: <504934.rc3068660837@nixpkgs.nixlore.dev>
In-Reply-To: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3068660837
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +      --converter-dir="$out/bin"\
> +      --src="working"\
> +      --output="$out/images"\
> +      --postfix="android"\
> +      --params="280,224"
> +  '';
> +  # var/www/onlyoffice/documentserver/server/DocService/docservice
> +  euro-office-documentserver = stdenv.mkDerivation {

Can't this be `stdenvNoCC`?
