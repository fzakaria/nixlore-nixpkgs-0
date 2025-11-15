From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottom: Fix application icon
Date: Sat, 15 Nov 2025 17:04:52 +0000
Message-ID: <461945.rc2530014360@nixpkgs.nixlore.dev>
In-Reply-To: <461945.patch.8a9cbc26fecc@nixpkgs.nixlore.dev>
References: <461945@nixpkgs.nixlore.dev> <461945.patch.8a9cbc26fecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461945#discussion_r2530014360
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bottom/package.nix b/pkgs/by-name/bo/bottom/package.nix
> @@ -33,6 +33,7 @@ rustPlatform.buildRustPackage rec {
>        --zsh target/tmp/bottom/completion/_btm
>  
>      install -Dm444 desktop/bottom.desktop -t $out/share/applications
> +    install -Dm644 assets/icons/bottom.svg -t $out/share/pixmaps

```suggestion
    install -Dm644 assets/icons/bottom.svg -t $out/share/icons/hicolor/scalable/apps
```

https://github.com/NixOS/nixpkgs/issues/428824
