From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxmatrix: init at 0-unstable-2024-06-17
Date: Wed, 16 Jul 2025 16:59:59 +0000
Message-ID: <425836.rc2210985183@nixpkgs.nixlore.dev>
In-Reply-To: <425836@nixpkgs.nixlore.dev>
References: <425836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425836#discussion_r2210985183
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2055,6 +2055,8 @@ with pkgs;
>  
>    csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };
>  
> +  cxxmatrix = callPackage ../by-name/cx/cxxmatrix/package.nix { };

```suggestion
```

This isn't needed. `by-name` packages are automatically included.
