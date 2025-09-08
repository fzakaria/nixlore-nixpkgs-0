From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apophenia: init at 1.0
Date: Mon, 08 Sep 2025 22:18:49 +0000
Message-ID: <440621.rc2331495799@nixpkgs.nixlore.dev>
In-Reply-To: <440621.patch.44118d7a9ea1@nixpkgs.nixlore.dev>
References: <440621@nixpkgs.nixlore.dev> <440621.patch.44118d7a9ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440621#discussion_r2331495799
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apophenia/package.nix b/pkgs/by-name/ap/apophenia/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Apophenia statistical C library (pkg branch)";
> +    homepage = "http://apophenia.info/";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ perihelion ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Apophenia statistical C library (pkg branch)";
    homepage = "http://apophenia.info/";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ perihelion ];
    platforms = lib.platforms.linux;
  };
```
