From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 11 Aug 2025 13:17:41 +0000
Message-ID: <432632.rc2266742055@nixpkgs.nixlore.dev>
In-Reply-To: <432632.rc2266709140@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev> <432632.rc2266709140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r2266742055
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr-jupyter/package.nix b/pkgs/by-name/ev/evcxr-jupyter/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    repo = "evcxr";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-8PjZFWUH76QrA8EI9Cx0sBCzocvSmnp84VD7Nv9QMc8=";
> +  };
> +
> +  cargoHash = "sha256-hE/O6lHC0o+nrN4vaQ155Nn2gZscpfsZ6o7IDi/IEjI=";
> +
> +  doCheck = false;

Can be very simple, like "Upstream tests failing".
