From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knope: init at 0.22.4
Date: Sat, 18 Apr 2026 12:16:55 +0000
Message-ID: <508140.rc3105131069@nixpkgs.nixlore.dev>
In-Reply-To: <508140.patch.782e108715d9@nixpkgs.nixlore.dev>
References: <508140@nixpkgs.nixlore.dev> <508140.patch.782e108715d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508140#discussion_r3105131069
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knope/package.nix b/pkgs/by-name/kn/knope/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "knope-dev";
> +    repo = "knope";
> +    tag = "knope/v${finalAttrs.version}";
> +    hash = "sha256-2lZhetmctKSfLXd7jvepm1+Vc0db1teryx6tehEHCJM=";
> +  };
> +
> +  cargoHash = "sha256-L7IT7nWinyWiuIwlBmGmHDyKB+o3LJBanHVFRQpWB+c=";
> +

```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ libgit2 ];

  env.LIBGIT2_NO_VENDOR = 1;
```

Let's devendor libgit2 if possible :)
