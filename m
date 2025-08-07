From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] y-cruncher: init at 0.8.6.9545
Date: Thu, 07 Aug 2025 20:37:13 +0000
Message-ID: <431795.rc2261346472@nixpkgs.nixlore.dev>
In-Reply-To: <431795.patch.94a8de68cc8c@nixpkgs.nixlore.dev>
References: <431795@nixpkgs.nixlore.dev> <431795.patch.94a8de68cc8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431795#discussion_r2261346472
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 y-cruncher -t $out/lib/y-cruncher/
> +    install -Dm755 Binaries/*~* -t $out/lib/y-cruncher/Binaries/
> +    install -Dm644 Binaries/Digits/*.txt -t "$out"/lib/y-cruncher/Binaries/Digits/
> +    install -Dm644 Custom\ Formulas/*.cfg -t "$out"/lib/y-cruncher/Custom\ Formulas/

```suggestion
    install -Dm644 Binaries/Digits/*.txt -t $out/lib/y-cruncher/Binaries/Digits/
    install -Dm644 Custom\ Formulas/*.cfg -t $out/lib/y-cruncher/Custom\ Formulas/
```
