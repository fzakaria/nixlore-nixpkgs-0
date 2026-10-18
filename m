From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkc: init at 0.6.0
Date: Sun, 18 Oct 2026 21:34:59 +0000
Message-ID: <507538.rc4308852644@nixpkgs.nixlore.dev>
In-Reply-To: <507538.patch.70d9b953aeec@nixpkgs.nixlore.dev>
References: <507538@nixpkgs.nixlore.dev> <507538.patch.70d9b953aeec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507538#discussion_r4308852644
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gkc/package.nix b/pkgs/by-name/gk/gkc/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp gkc $out/bin
> +    runHook postInstall
> +  '';

```suggestion
```
this can be removed, as it matches the default behavior :)
