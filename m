From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycwd: init at 5676daf
Date: Mon, 15 Dec 2025 21:56:13 +0000
Message-ID: <471155.rc2620992808@nixpkgs.nixlore.dev>
In-Reply-To: <471155.r3580343368@nixpkgs.nixlore.dev>
References: <471155@nixpkgs.nixlore.dev> <471155.r3580343368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471155#discussion_r2620992808
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yc/ycwd/package.nix b/pkgs/by-name/yc/ycwd/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-HTlIcrn/QtyY2vLxfeC2RXD1mniWYE7m/rV1QBI4PZc=";
> +
> +  meta = {
> +    description = "Helps replace xcwd on Wayland compositors";
> +    homepage = "https://github.com/blinry/ycwd";
> +    license = lib.licenses.gpl3Only;

is this correct? `GPL-3.0-or-later` is set in crate's metadata
https://github.com/blinry/ycwd/blob/5676dafe3700ac76e071424a47407186a08d1c77/Cargo.toml#L10
