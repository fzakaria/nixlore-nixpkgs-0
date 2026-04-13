From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Mon, 13 Apr 2026 13:58:43 +0000
Message-ID: <505206.rc3073481809@nixpkgs.nixlore.dev>
In-Reply-To: <505206.patch.24db1431ef2d@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev> <505206.patch.24db1431ef2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#discussion_r3073481809
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/okapi-ed/package.nix b/pkgs/by-name/ok/okapi-ed/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "okapi";
> +
> +  inherit src version;
> +
> +  cargoLock.lockFile = ./Cargo.lock;

Adding a `Cargo.lock` to the nixpkgs repository is highly discouraged. Instead, please set `cargoHash`.
