From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sun, 08 Mar 2026 17:44:19 +0000
Message-ID: <486412.rc2902180095@nixpkgs.nixlore.dev>
In-Reply-To: <486412.rc2878325648@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.rc2878325648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2902180095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      GOTOOLCHAIN=go1.26.0 wails build -compiler '${go_1_26}/bin/go' -tags webkit2_41 -o spotiflac
> +    '';
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    GOTOOLCHAIN=go1.26.0 wails build -compiler '${go_1_26}/bin/go' -tags webkit2_41 -o spotiflac

```suggestion
    wails build -tags webkit2_41 -o spotiflac
```
