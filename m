From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdcc-cli: Init with 0.1.0
Date: Mon, 21 Jul 2025 04:42:16 +0000
Message-ID: <427039.rc2218174581@nixpkgs.nixlore.dev>
In-Reply-To: <427039.r3036465110@nixpkgs.nixlore.dev>
References: <427039@nixpkgs.nixlore.dev> <427039.r3036465110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427039#discussion_r2218174581
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16599,4 +16599,6 @@ with pkgs;
>    davis = callPackage ../by-name/da/davis/package.nix {
>      php = php83; # https://github.com/tchapi/davis/issues/195
>    };
> +
> +  xdcc-cli = callPackage ../by-name/xd/xdcc-cli/package.nix { };

```suggestion
```
`pkgs/by-name` automatically populates top level, no need to specify it here
