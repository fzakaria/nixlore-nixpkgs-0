From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jspecify: init at 1.0.0
Date: Fri, 15 Aug 2025 04:26:12 +0000
Message-ID: <433781.rc2278197786@nixpkgs.nixlore.dev>
In-Reply-To: <433781.rc2278130837@nixpkgs.nixlore.dev>
References: <433781@nixpkgs.nixlore.dev> <433781.rc2278130837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433781#discussion_r2278197786
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jspecify/package.nix b/pkgs/by-name/js/jspecify/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm444 ${finalAttrs.src.jar} $out/share/java/${finalAttrs.pname}-${finalAttrs.version}.jar
> +
> +    runHook postInstall
> +  '';
> +

I read about this. I will merge it in and try generating the update script.
