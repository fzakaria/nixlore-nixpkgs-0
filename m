From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] launchnext: init at 2.3.0
Date: Sun, 08 Mar 2026 03:23:51 +0000
Message-ID: <496651.rc2901217643@nixpkgs.nixlore.dev>
In-Reply-To: <496651.patch.7fd7be964e35@nixpkgs.nixlore.dev>
References: <496651@nixpkgs.nixlore.dev> <496651.patch.7fd7be964e35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496651#discussion_r2901217643
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/launchnext/package.nix b/pkgs/by-name/la/launchnext/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = {
> +    description = "Bring Launchpad back in MacOS26+, highly customizable, powerful, free.";
> +    homepage = "https://closex.org/launchnext/";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [
> +      Renna42
> +    ];
> +    platforms = lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.darwin;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
