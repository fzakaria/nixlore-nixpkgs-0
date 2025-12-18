From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-sans-flex: init
Date: Thu, 18 Dec 2025 13:52:39 +0000
Message-ID: <471699.rc2631189718@nixpkgs.nixlore.dev>
In-Reply-To: <471699.patch.785e4df1e01d@nixpkgs.nixlore.dev>
References: <471699@nixpkgs.nixlore.dev> <471699.patch.785e4df1e01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471699#discussion_r2631189718
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-sans-flex/package.nix b/pkgs/by-name/go/google-sans-flex/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 *.ttf -t $out/share/fonts/truetype
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

please, use `lib` whenever it' needed, like `meta.maintainers` and `meta.platforms`, using it here is a bad practice
