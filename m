From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coverage-reporter: init at 0.6.17
Date: Sat, 11 Oct 2025 21:39:35 +0000
Message-ID: <442704.rc2423144202@nixpkgs.nixlore.dev>
In-Reply-To: <442704.rc2423141854@nixpkgs.nixlore.dev>
References: <442704@nixpkgs.nixlore.dev> <442704.rc2423141854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442704#discussion_r2423144202
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coverage-reporter/package.nix b/pkgs/by-name/co/coverage-reporter/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 bin/coveralls $out/bin/coveralls
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Self-contained, universal coverage uploader binary";

fixed!
