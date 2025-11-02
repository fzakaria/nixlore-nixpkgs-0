From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] literata: Init at 3.103
Date: Sun, 02 Nov 2025 18:41:05 +0000
Message-ID: <434831.rc2484949297@nixpkgs.nixlore.dev>
In-Reply-To: <434831.patch.c48bf3ff04c0@nixpkgs.nixlore.dev>
References: <434831@nixpkgs.nixlore.dev> <434831.patch.c48bf3ff04c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434831#discussion_r2484949297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/literata/package.nix b/pkgs/by-name/li/literata/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/share/fonts/truetype
> +    find . -name "*.ttf" -exec cp {} "$out/share/fonts/truetype/" \;
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A serif typeface designed for ebooks and optimized for reading";

```suggestion
    description = "Serif typeface designed for ebooks and optimized for reading";
```
