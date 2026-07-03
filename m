From: "MacaylaMarvelous81" <MacaylaMarvelous81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fire-alpaca: init at 2.16.3
Date: Fri, 03 Jul 2026 05:10:34 +0000
Message-ID: <533820.rc3517591785@nixpkgs.nixlore.dev>
In-Reply-To: <533820.patch.887786d0406e@nixpkgs.nixlore.dev>
References: <533820@nixpkgs.nixlore.dev> <533820.patch.887786d0406e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533820#discussion_r3517591785
X-GitHub-Login: MacaylaMarvelous81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fire-alpaca/package.nix b/pkgs/by-name/fi/fire-alpaca/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +      worldwide, supports 10 languages.
> +    '';
> +    homepage = "https://firealpaca.com";
> +    license = lib.licenses.unfree;
> +    mainProgram = "fire-alpaca";
> +    maintainers = with lib.maintainers; [ yiyu ];
> +    platforms = [
> +      "aarch64-darwin"

```suggestion
      "aarch64-darwin"
      "x86_64-darwin"
```
```
$ file MacOS/FireAlpaca
MacOS/FireAlpaca: Mach-O universal binary with 2 architectures: [x86_64:\012- Mach-O 64-bit x86_64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|PIE|HAS_TLV_DESCRIPTORS>] [\012- arm64]
```
It looks like the program is also built for `x86_64-darwin`.
