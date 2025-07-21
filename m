From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 20:41:25 +0000
Message-ID: <427071.rc2220276475@nixpkgs.nixlore.dev>
In-Reply-To: <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220276475
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +    description = "Pike programming language";
> +    longDescription = ''
> +      Pike is a dynamic programming language with a syntax similar to Java and C.
> +      It is simple to learn, does not require long compilation passes and has
> +      powerful built-in data types allowing simple and really fast data manipulation.
> +    '';
> +    homepage = "https://pike.lysator.liu.se/";
> +    license = with licenses; [ gpl2Only ];

It is licensed under several different licenses:
https://github.com/pikelang/Pike/blob/fe302e7648cdfe069e45cb1a9b79a654ea257def/COPYING#L1-L3

```suggestion
    license = with licenses; [ 
      gpl2Only
      #or
      lgpl2Plus
      # or
      mpl20
    ];
```
