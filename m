From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 6.2.12 -> 15.1.0, add columnar
Date: Sun, 02 Nov 2025 01:22:09 +0000
Message-ID: <451922.rc2484054242@nixpkgs.nixlore.dev>
In-Reply-To: <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
References: <451922@nixpkgs.nixlore.dev> <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451922#discussion_r2484054242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/columnar.nix b/pkgs/by-name/ma/manticoresearch/columnar.nix
> @@ -0,0 +1,160 @@
> [...]
> +      platforms = lib.platforms.all;
> +    };
> +  });
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "manticore-columnar";
> +  version = numericVersion;
> +  src = columnarSource;

```suggestion

  outputs = [
    "out"
    "dev"
  ];

  src = columnarSource;
```
