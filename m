From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoshare: init at 1.5.1
Date: Sat, 20 Dec 2025 12:28:50 +0000
Message-ID: <472616.rc2637087533@nixpkgs.nixlore.dev>
In-Reply-To: <472616.patch.329053fcf7c8@nixpkgs.nixlore.dev>
References: <472616@nixpkgs.nixlore.dev> <472616.patch.329053fcf7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472616#discussion_r2637087533
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picoshare/package.nix b/pkgs/by-name/pi/picoshare/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "-X github.com/mtlynch/picoshare/v2/build.unixTime=0"
> +    # the app displays the version in the "system > information" menu
> +    "-X github.com/mtlynch/picoshare/v2/build.Version=${finalAttrs.version}"
> +  ];
> +
> +  buildInputs = lib.optional litestreamSupport litestream;
> +
> +  doCheck = true;

```suggestion
```
default true for go
