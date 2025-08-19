From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] literata: Init at 3.103
Date: Tue, 19 Aug 2025 05:19:27 +0000
Message-ID: <434831.rc2284085835@nixpkgs.nixlore.dev>
In-Reply-To: <434831.r3130686576@nixpkgs.nixlore.dev>
References: <434831@nixpkgs.nixlore.dev> <434831.r3130686576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434831#discussion_r2284085835
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/literata/default.nix b/pkgs/data/fonts/literata/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  stdenvNoCC,
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "literata";
> +  version = "3.103";
> +
> +  src = final.fetchzip {
> +    url = "https://github.com/googlefonts/literata/releases/download/${version}/${version}.zip";

```suggestion
    url = "https://github.com/googlefonts/literata/releases/download/${finalAttrs.version}/${finalAttrs.version}.zip";
```
