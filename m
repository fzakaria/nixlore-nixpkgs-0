From: "r-xyz" <r-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: 3.8.0 -> 3.11.0; add update script; add ulysseszhan to maintainers
Date: Mon, 28 Sep 2026 20:24:46 +0000
Message-ID: <566080.rc4126685805@nixpkgs.nixlore.dev>
In-Reply-To: <566080.patch.0f8428d8cb19@nixpkgs.nixlore.dev>
References: <566080@nixpkgs.nixlore.dev> <566080.patch.0f8428d8cb19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566080#discussion_r4126685805
X-GitHub-Login: r-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
> @@ -45,34 +52,43 @@ let
> [...]
> +  version = "3.10.0";
>    src = fetchurl {
> -    url = "https://dl.genymotion.com/releases/genymotion-${version}/genymotion-${version}-linux_x64.bin";
> -    name = "genymotion-${version}-linux_x64.bin";
> -    sha256 = "sha256-Tgp9ud/Tq0K9ADf/POr+luuFm+QBWMucjKTbELbIveo=";
> +    url = "https://dl.genymotion.com/releases/genymotion-${finalAttrs.version}/genymotion-${finalAttrs.version}-linux_x64.run";
> +    name = "genymotion-${finalAttrs.version}-linux_x64.run";
> +    hash = "sha256-y5kkAJpRt9EOYAmgos0+X6XFPgd2z2XEtCq76vAVt8c=";

```suggestion
    hash = "sha256-jNcnr0C0N6UGdN9qZqRnFZnJhuo/Ft5j/CG7s5TKBS8=";
```
