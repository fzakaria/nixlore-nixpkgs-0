From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-typeracer: 2.1.3 -> 2.1.5
Date: Sat, 15 Nov 2025 05:03:25 +0000
Message-ID: <434238.rc2529580630@nixpkgs.nixlore.dev>
In-Reply-To: <434238.patch.4df2ede0b337@nixpkgs.nixlore.dev>
References: <434238@nixpkgs.nixlore.dev> <434238.patch.4df2ede0b337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434238#discussion_r2529580630
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-typeracer/package.nix b/pkgs/by-name/te/terminal-typeracer/package.nix
> @@ -35,14 +33,14 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    OPENSSL_NO_VENDOR = 1;
> -  LIBGIT2_NO_VENDOR = 1;
> +  LIBGIT2_NO_VENDOR = 0;

```suggestion
  env = {
    OPENSSL_NO_VENDOR = 1;
    LIBGIT2_NO_VENDOR = 0;
  };
```
