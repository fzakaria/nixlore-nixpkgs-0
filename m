From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 08:57:34 +0000
Message-ID: <566754.rc4102884009@nixpkgs.nixlore.dev>
In-Reply-To: <566754.patch.8f6784c045a8@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev> <566754.patch.8f6784c045a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4102884009
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +    meta = {
> +      maintainers = with lib.maintainers; [
> +        sinavir
> +      ];
> +      description = "Grist is the evolution of spreadsheets";
> +      homepage = "https://github.com/gristlabs/grist-core";
> +      license = if enterpriseEdition then lib.unfree else lib.licenses.asl20;
> +      platforms = lib.platforms.all;

```suggestion
      platforms = lib.platforms.linux;
```
