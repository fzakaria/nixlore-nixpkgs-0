From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cooldown: init at 0.3.4
Date: Mon, 03 Aug 2026 18:49:51 +0000
Message-ID: <548659.rc3706845373@nixpkgs.nixlore.dev>
In-Reply-To: <548659.patch.ea61bc36d528@nixpkgs.nixlore.dev>
References: <548659@nixpkgs.nixlore.dev> <548659.patch.ea61bc36d528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548659#discussion_r3706845373
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-cooldown/package.nix b/pkgs/by-name/ca/cargo-cooldown/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-MQUr/twr2vbLgGhPavrVtnBbT4N5O0c2XFwL9+FGdqE=";
> +
> +  # Integration tests and some unit tests require network access (crates.io registry) which breaks
> +  # in the Nix sandbox.
> +  cargoTestFlags = [ "--bin=cargo-cooldown" ];
> +  checkFlags = [

Do these two need to be different?
