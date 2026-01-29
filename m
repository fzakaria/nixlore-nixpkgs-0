From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalker: 2.2.1 -> 2.2.2
Date: Thu, 29 Jan 2026 21:39:37 +0000
Message-ID: <484939.rc2743667078@nixpkgs.nixlore.dev>
In-Reply-To: <484939.patch.742973e3d1bc@nixpkgs.nixlore.dev>
References: <484939@nixpkgs.nixlore.dev> <484939.patch.742973e3d1bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484939#discussion_r2743667078
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalker/package.nix b/pkgs/by-name/ka/kalker/package.nix
> @@ -10,26 +10,18 @@
> [...]
> -    # Can be removed on next release
> -    (fetchpatch {
> -      name = "bump_cargo_deps.patch";
> -      url = "https://github.com/PaddiM8/kalker/commit/81bf66950a9dfeca4ab5fdd12774c93e40021eb1.patch";
> -      hash = "sha256-XT8jXTMIMOFw8OieoQM7IkUqw3SDi1c9eE1cD15BI9I=";
> -    })
> -  ];
> +  cargoPatches = [ ];

```suggestion
```
