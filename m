From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 24 Jan 2026 17:34:42 +0000
Message-ID: <479368.rc2724420300@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2687685015@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2687685015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2724420300
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/opt/hytale-launcher
> +      cp -r . $out/opt/hytale-launcher/
> +      chmod +x $out/opt/hytale-launcher/hytale-launcher
> +      runHook postInstall
> +    '';
> +  };

Done.
