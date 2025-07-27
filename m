From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palettum: init at 0.6.1
Date: Sun, 27 Jul 2025 09:38:16 +0000
Message-ID: <428795.rc2233886413@nixpkgs.nixlore.dev>
In-Reply-To: <428795.patch.dc01c7e26fa0@nixpkgs.nixlore.dev>
References: <428795@nixpkgs.nixlore.dev> <428795.patch.dc01c7e26fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428795#discussion_r2233886413
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palettum/package.nix b/pkgs/by-name/pa/palettum/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "palettum";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-xJGXLJPsfrU/BiS2GuEoJNbXaQZbbkZaArf4otiUqqA=";
> +  };
> +
> +  cargoHash = "sha256-c1Xx7U7OU9hcjHNEkFAJ1dYksZq0rL6QcSKGGXuUJYY=";
> +
> +  strictDeps = true;

```suggestion

```
Already set by Rust builder: https://github.com/NixOS/nixpkgs/blob/daaa22f563e4dc53cd1350efc83cafddcd03ed55/pkgs/build-support/rust/build-rust-package/default.nix#L163
