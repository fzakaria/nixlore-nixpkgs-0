From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] literata: Init at 3.103
Date: Tue, 19 Aug 2025 05:19:39 +0000
Message-ID: <434831.rc2284086100@nixpkgs.nixlore.dev>
In-Reply-To: <434831.r3130686576@nixpkgs.nixlore.dev>
References: <434831@nixpkgs.nixlore.dev> <434831.r3130686576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434831#discussion_r2284086100
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/literata/default.nix b/pkgs/data/fonts/literata/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = with final.lib; {
> +    description = "A serif typeface designed for ebooks and optimized for reading";
> +    homepage = "https://github.com/googlefonts/literata";
> +    license = licenses.ofl;
> +    maintainers = with lib.maintainers; [ xavwe ];
> +    platforms = lib.platforms.all;
> +  };
> +}

```suggestion
})
```
