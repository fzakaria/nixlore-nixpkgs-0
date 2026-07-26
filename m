From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rounded-mgenplus: use mirror URL, modernize, add shadowrz to maintainers
Date: Sun, 26 Jul 2026 17:28:00 +0000
Message-ID: <544411.rc3653030814@nixpkgs.nixlore.dev>
In-Reply-To: <544411.patch.a91423266a9f@nixpkgs.nixlore.dev>
References: <544411@nixpkgs.nixlore.dev> <544411.patch.a91423266a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544411#discussion_r3653030814
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rounded-mgenplus/package.nix b/pkgs/by-name/ro/rounded-mgenplus/package.nix
> @@ -10,27 +11,25 @@ stdenvNoCC.mkDerivation rec {
>    version = "20150602";
>  
>    src = fetchurl {
> -    url = "https://osdn.jp/downloads/users/8/8598/${pname}-${version}.7z";
> +    url = "mirror://osdn/users/8/8598/${pname}-${version}.7z";
>      hash = "sha256-7OpnZJc9k5NiOPHAbtJGMQvsMg9j81DCvbfo0f7uJcw=";
>    };

```suggestion
  __srtucturedAttrs = true;
  strictDeps = true;

```
