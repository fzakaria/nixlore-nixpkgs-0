From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-zip: init at 0.7.2
Date: Thu, 18 Dec 2025 07:29:07 +0000
Message-ID: <471827.rc2629909161@nixpkgs.nixlore.dev>
In-Reply-To: <471827.patch.b00b1bbc6900@nixpkgs.nixlore.dev>
References: <471827@nixpkgs.nixlore.dev> <471827.patch.b00b1bbc6900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471827#discussion_r2629909161
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuse-zip/package.nix b/pkgs/by-name/fu/fuse-zip/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "prefix=$(out)"
> +  ];
> +
> +  buildFlags = [
> +    "release"
> +  ];
> +
> +  # Missing TCL libraries in Nixpkgs and I don't understand how to get them working

those would need to 
```suggestion
  # Required TCL libraries not in Nixpkgs
```
