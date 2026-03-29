From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hack-font: use installFonts
Date: Sun, 29 Mar 2026 22:30:28 +0000
Message-ID: <504355.rc3006863776@nixpkgs.nixlore.dev>
In-Reply-To: <504355.patch.254ce4fd60ec@nixpkgs.nixlore.dev>
References: <504355@nixpkgs.nixlore.dev> <504355.patch.254ce4fd60ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504355#discussion_r3006863776
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hack-font/package.nix b/pkgs/by-name/ha/hack-font/package.nix
> @@ -2,24 +2,23 @@
> [...]
>  
>  stdenvNoCC.mkDerivation rec {
>    pname = "hack-font";
>    version = "3.003";
>  
> +  outputs = [
> +    "out"
> +  ];

out is implicit by default!
```suggestion
```
