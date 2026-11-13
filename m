From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crlite: init at 1.0.45-unstable-2026-11-30
Date: Fri, 13 Nov 2026 17:53:26 +0000
Message-ID: <580602.rc4566756959@nixpkgs.nixlore.dev>
In-Reply-To: <580602.rc4566347333@nixpkgs.nixlore.dev>
References: <580602@nixpkgs.nixlore.dev> <580602.rc4566347333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580602#discussion_r4566756959
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-create-cascade/package.nix b/pkgs/by-name/ru/rust-create-cascade/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoLock.lockFile = ./Cargo.lock;
> +
> +  meta = {
> +    description = "Tool for building CRLite certificate revocation filters";
> +    homepage = "https://github.com/mozilla/crlite";
> +    changelog = "https://github.com/mozilla/crlite/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mpl20;
> +    maintainers = [ lib.maintainers.skyesoss ];

Thanks, I'll take you up on that
