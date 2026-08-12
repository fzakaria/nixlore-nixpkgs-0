From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klayout: 0.30.8 -> 0.30.10
Date: Wed, 12 Aug 2026 09:40:22 +0000
Message-ID: <551803.rc3765253784@nixpkgs.nixlore.dev>
In-Reply-To: <551803.patch.38bcb89862aa@nixpkgs.nixlore.dev>
References: <551803@nixpkgs.nixlore.dev> <551803.patch.38bcb89862aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551803#discussion_r3765253784
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klayout/package.nix b/pkgs/by-name/kl/klayout/package.nix
> @@ -19,13 +19,13 @@
> [...]
>      owner = "KLayout";
>      repo = "klayout";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-RjMH6hrc0jyCLgG1D6cztBp5Fb3W5HgTxVTfI2bxgCs=";
> +    hash = "sha256-ruM9+aD0k5RRpHMAzNNGtU5Xb2rmzz6yIsxxyHVcwRs=";
>    };
>  
>    strictDeps = true;

```suggestion
  __structruredAttrs = true;
  strictDeps = true;
```
