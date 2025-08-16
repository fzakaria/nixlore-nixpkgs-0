From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmsdos: init at unstable-2021-02-06
Date: Sat, 16 Aug 2025 11:24:31 +0000
Message-ID: <433974.rc2280386257@nixpkgs.nixlore.dev>
In-Reply-To: <433974.patch.55571c837dc9@nixpkgs.nixlore.dev>
References: <433974@nixpkgs.nixlore.dev> <433974.patch.55571c837dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433974#discussion_r2280386257
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmsdos/package.nix b/pkgs/by-name/dm/dmsdos/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "dmsdos";
> +    rev = "c9044d509969d3d1467b781c08233e15c1da7a13";
> +    hash = "sha256-oGVkDf1gFaSMRpvHq4GNLN8htBm/sYawZeVwiqQxjL8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];

```suggestion
  nativeBuildInputs = [ cmake ];
```
