From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Tue, 01 Sep 2026 02:12:38 +0000
Message-ID: <558022.rc3900156694@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.ffc359ecf212@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.ffc359ecf212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r3900156694
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phrog/package.nix b/pkgs/by-name/ph/phrog/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-ojr5k6eYONMNDk/DwWU6RxCDv9TrnUskFqL+2X0DIT0=";
> +  };
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  cargoLock.lockFile = ./Cargo.lock;

Maybe this lockfile can be unvendored and replaced with a cargo hash, unless the upstream one is broken?
