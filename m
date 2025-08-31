From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Sun, 31 Aug 2025 19:16:13 +0000
Message-ID: <438978.rc2312594457@nixpkgs.nixlore.dev>
In-Reply-To: <438978.r3171765081@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.r3171765081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2312594457
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -379,6 +379,8 @@ with pkgs;
>      catch2 = catch2_3;
>    };
>  
> +  eiffel-studio = callPackage ../by-name/ei/eiffel-studio-bin/package.nix { };
> +

```suggestion
```
`by-name` is populated specifically not to be included in `top-level/all-packages.nix`
