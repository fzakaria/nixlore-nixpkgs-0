From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.7 -> 0.8.2
Date: Thu, 14 Aug 2025 08:49:09 +0000
Message-ID: <432666.rc2275945166@nixpkgs.nixlore.dev>
In-Reply-To: <432666.patch.3e9c061f090b@nixpkgs.nixlore.dev>
References: <432666@nixpkgs.nixlore.dev> <432666.patch.3e9c061f090b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432666#discussion_r2275945166
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
> @@ -4,24 +4,33 @@
> [...]
> +    pkg-config
> +    rustPlatform.bindgenHook
>    ];
>  
> +  buildInputs = [ libclang ];
> +
> +  env.LIBCLANG_PATH = "${lib.getLib libclang}/lib";
> +

```suggestion
```

`rustPlatform.bindgenHook` already covers them, I think?
