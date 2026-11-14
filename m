From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nh: 4.4.2 -> 4.5.0
Date: Sat, 14 Nov 2026 03:02:50 +0000
Message-ID: <578415.rc4571124929@nixpkgs.nixlore.dev>
In-Reply-To: <578415.rc4564089612@nixpkgs.nixlore.dev>
References: <578415@nixpkgs.nixlore.dev> <578415.rc4564089612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578415#discussion_r4571124929
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -1,46 +1,140 @@
> [...]
> +    owner = "nix-community";
> +    repo = "nh";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-MZk0y+/pHzZahqL162aLfTaHaeNVa4rONRyRFnPPsGs=";
> +  };
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

Indeed:

https://github.com/NixOS/nixpkgs/blob/314a98b7ceea97568dcaa38c4a1fb5e6e871154e/pkgs/build-support/rust/build-rust-package/default.nix#L171
