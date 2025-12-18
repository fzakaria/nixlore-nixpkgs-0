From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-zip: init at 0.7.2
Date: Thu, 18 Dec 2025 07:20:29 +0000
Message-ID: <471827.rc2629880570@nixpkgs.nixlore.dev>
In-Reply-To: <471827.patch.b00b1bbc6900@nixpkgs.nixlore.dev>
References: <471827@nixpkgs.nixlore.dev> <471827.patch.b00b1bbc6900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471827#discussion_r2629880570
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuse-zip/package.nix b/pkgs/by-name/fu/fuse-zip/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "release"
> +  ];
> +
> +  # Missing TCL libraries in Nixpkgs and I don't understand how to get them working
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://bitbucket.org/agalanin/fuse-zip/";

```suggestion
    homepage = "https://bitbucket.org/agalanin/fuse-zip";
```
