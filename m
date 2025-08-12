From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: enable hardware video decode & improve wayland experience.
Date: Tue, 12 Aug 2025 12:15:24 +0000
Message-ID: <432832.rc2269649280@nixpkgs.nixlore.dev>
In-Reply-To: <432832.patch.e8ae7508cae9@nixpkgs.nixlore.dev>
References: <432832@nixpkgs.nixlore.dev> <432832.patch.e8ae7508cae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432832#discussion_r2269649280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -32,6 +33,10 @@ stdenv.mkDerivation {
>      dpkg
>    ];
>  
> +  buildInputs = [
> +    libva
> +  ];
> +

```suggestion
```
