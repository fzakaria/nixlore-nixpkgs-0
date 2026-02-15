From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qobuz-player: init at 0.7.1
Date: Sun, 15 Feb 2026 12:19:45 +0000
Message-ID: <488148.rc2809183047@nixpkgs.nixlore.dev>
In-Reply-To: <488148.rc2782426392@nixpkgs.nixlore.dev>
References: <488148@nixpkgs.nixlore.dev> <488148.rc2782426392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488148#discussion_r2809183047
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qobuz-player/package.nix b/pkgs/by-name/qo/qobuz-player/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    alsa-lib
> +    openssl
> +  ];
> +

It tests that the binary works as well as verifies that the binary reports the version that is expected. If either fails, it acts as an early failure indicator/means that someone should investigate the failure. 

Plus it's considered a best practice within nixpkgs
