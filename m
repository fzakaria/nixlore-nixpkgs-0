From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intelli-shell: 0.2.7 -> 3.2.3
Date: Fri, 03 Oct 2025 18:37:12 +0000
Message-ID: <447785.rc2402971348@nixpkgs.nixlore.dev>
In-Reply-To: <447785.patch.6dd8ec6dea48@nixpkgs.nixlore.dev>
References: <447785@nixpkgs.nixlore.dev> <447785.patch.6dd8ec6dea48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447785#discussion_r2402971348
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
> @@ -11,28 +11,38 @@
> [...]
>      sqlite
>      zlib
>    ];
>  
> +  checkNoDefaultFeatures = true;
> +  checkFeatures = [
> +    "extra-features"
> +  ];

```suggestion
```
no need -- when unspecified, they default to `build*Features`: https://nixos.org/manual/nixpkgs/unstable/#cargo-features
