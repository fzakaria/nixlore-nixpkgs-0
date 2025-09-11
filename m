From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brush-splat: init at 0.2.0
Date: Thu, 11 Sep 2025 16:53:07 +0000
Message-ID: <442003.rc2341767711@nixpkgs.nixlore.dev>
In-Reply-To: <442003.patch.679309d85d89@nixpkgs.nixlore.dev>
References: <442003@nixpkgs.nixlore.dev> <442003.patch.679309d85d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442003#discussion_r2341767711
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brush-splat/package.nix b/pkgs/by-name/br/brush-splat/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-IvsHYCM/M2hHozzKwovgXpcW1b7MSEGneU62y1k8U9U=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) src;
> +    hash = "sha256-7cJj5L8ggkBP9SDaYMtY9xIAHVAhi8cTD/0pncUaHbI=";
> +  };

```suggestion
  cargoHash = "";
```
`fetchCargoVendor` is enabled by default now.
