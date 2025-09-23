From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xiaomi-cloud-tokens-extractor: init at 1.4.0
Date: Tue, 23 Sep 2025 15:23:39 +0000
Message-ID: <440592.rc2372699142@nixpkgs.nixlore.dev>
In-Reply-To: <440592.rc2366181309@nixpkgs.nixlore.dev>
References: <440592@nixpkgs.nixlore.dev> <440592.rc2366181309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440592#discussion_r2372699142
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xiaomi-cloud-tokens-extractor/package.nix b/pkgs/by-name/xi/xiaomi-cloud-tokens-extractor/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    patchShebangs token_extractor.py
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    cp token_extractor.py "$out/bin/"

I don't see the point of changing upstream file name.
