From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.yojson:_2.2.2_=E2=86=92_3.0.0?=
Date: Fri, 19 Dec 2025 08:51:29 +0000
Message-ID: <470071.rc2634241585@nixpkgs.nixlore.dev>
In-Reply-To: <470071.rc2634086693@nixpkgs.nixlore.dev>
References: <470071@nixpkgs.nixlore.dev> <470071.rc2634086693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470071#discussion_r2634241585
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/github/unix.nix b/pkgs/development/ocaml-modules/github/unix.nix
> @@ -12,6 +13,14 @@ buildDunePackage {
> [...]
> +  patches = [
> +    # Compatibility with yojson 3.0
> +    (fetchpatch {
> +      url = "https://github.com/mirage/ocaml-github/commit/487d7d413363921a8ffbb941610c2f71c811add8.patch";
> +      hash = "sha256-ThCsWRQKmlRg7rk8tlorsO87v8RWnBvocHDvgg/WWMA=";
> +    })
> +  ];
> +

Can we do that in an other PR?
