From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radioboat: 0.3.0 -> 0.6.0
Date: Sat, 18 Apr 2026 22:11:43 +0000
Message-ID: <511128.rc3105916500@nixpkgs.nixlore.dev>
In-Reply-To: <511128.patch.487431d6b075@nixpkgs.nixlore.dev>
References: <511128@nixpkgs.nixlore.dev> <511128.patch.487431d6b075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511128#discussion_r3105916500
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radioboat/package.nix b/pkgs/by-name/ra/radioboat/package.nix
> @@ -2,39 +2,43 @@
> [...]
> -    "-s"
> -    "-w"
> -    "-X github.com/slashformotion/radioboat/internal/buildinfo.Version=${finalAttrs.version}"
> -  ];
> +  __structuredAttrs = true;
> +
> +  strictDeps = true;
> +

This is already [enabled by default for buildRustPackage](https://github.com/NixOS/nixpkgs/blob/b4aad002cb5faac21e6bda5cc114966cd5c72e8b/pkgs/build-support/rust/build-rust-package/default.nix#L176).


```suggestion
```
