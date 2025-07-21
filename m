From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 20:45:55 +0000
Message-ID: <427071.rc2220287058@nixpkgs.nixlore.dev>
In-Reply-To: <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220287058
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +      Pike is a dynamic programming language with a syntax similar to Java and C.
> +      It is simple to learn, does not require long compilation passes and has
> +      powerful built-in data types allowing simple and really fast data manipulation.
> +    '';
> +    homepage = "https://pike.lysator.liu.se/";
> +    license = with licenses; [ gpl2Only ];
> +    maintainers = with maintainers; [ siraben ];
> +    platforms = platforms.linux;

```suggestion
    platforms = with lib.platforms; unix ++ windows;
```
