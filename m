From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 13 Jan 2026 16:21:54 +0000
Message-ID: <479368.rc2687137601@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2684142930@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2684142930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2687137601
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    mkdir -p "$out/Applications" "$out/bin"
> +    cp -r hytale-launcher.app "$out/Applications/"
> +    makeWrapper "$out/Applications/hytale-launcher.app/Contents/MacOS/hytale-launcher" "$out/bin/hytale-launcher"
> +  ''
> +  + ''
> +    runHook postInstall
> +  '';
> +

The prefetched hash differs from the hash that `fetchzip` wants, which is weird because I've seen it working for another package, sorry for my lack of testing.
