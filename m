From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shantell-sans: init at 1.011
Date: Mon, 01 Jun 2026 10:24:03 +0000
Message-ID: <526443.rc3333379381@nixpkgs.nixlore.dev>
In-Reply-To: <526443.patch.245d220928cc@nixpkgs.nixlore.dev>
References: <526443@nixpkgs.nixlore.dev> <526443.patch.245d220928cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526443#discussion_r3333379381
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shantell-sans/package.nix b/pkgs/by-name/sh/shantell-sans/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A marker-style variable font by ArrowType and Shantell Martin";
> +    homepage = "https://github.com/arrowtype/shantell-sans";
> +    license = licenses.ofl;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.benhaskins ];
> +  };

```suggestion
  meta = {
    description = "A marker-style variable font by ArrowType and Shantell Martin";
    homepage = "https://github.com/arrowtype/shantell-sans";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ benhaskins ];
  };
```
Cleaner this way
