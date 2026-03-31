From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpantom-lsp: init at 0.7.0
Date: Tue, 31 Mar 2026 00:36:01 +0000
Message-ID: <504192.rc3012852383@nixpkgs.nixlore.dev>
In-Reply-To: <504192.patch.0b46bb1b0a91@nixpkgs.nixlore.dev>
References: <504192@nixpkgs.nixlore.dev> <504192.patch.0b46bb1b0a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504192#discussion_r3012852383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpantom-lsp/package.nix b/pkgs/by-name/ph/phpantom-lsp/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    repo = "phpstorm-stubs";
> +    rev = "3327932472f512d2eb9e122b19702b335083fd9d";
> +    hash = "sha256-WN5DAvaw4FfHBl2AqSo1OcEthUm3lOpikdB78qy3cyY=";
> +  };
> +
> +  postPatch = ''
> +    mkdir -p stubs/jetbrains
> +    cp -a $stubsSrc stubs/jetbrains/phpstorm-stubs

```suggestion
    cp -a ${stubsSrc} stubs/jetbrains/phpstorm-stubs
```
