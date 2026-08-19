From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Wed, 19 Aug 2026 16:36:15 +0000
Message-ID: <519494.rc3814903408@nixpkgs.nixlore.dev>
In-Reply-To: <519494.patch.08392c4798a3@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev> <519494.patch.08392c4798a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#discussion_r3814903408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  sourceRoot = "${src.name}/${pname}";
> +
> +  cargoHash = "sha256-gkbD1N4veXhETwc5uzL/eq7a6naGq6suqJOAp53suFI=";
> +
> +  env.RUSTFLAGS = "-C linker=wasm-ld";
> +  nativeBuildInputs = [ lld ];
> +
> +  passthru.updateScript = nix-update-script { };

This will not work as the source is inherited
