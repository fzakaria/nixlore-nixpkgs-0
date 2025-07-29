From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caesium-image-compressor: init at 2.8.5
Date: Tue, 29 Jul 2025 14:14:23 +0000
Message-ID: <429347.rc2239991366@nixpkgs.nixlore.dev>
In-Reply-To: <429347.rc2239865979@nixpkgs.nixlore.dev>
References: <429347@nixpkgs.nixlore.dev> <429347.rc2239865979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429347#discussion_r2239991366
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcaesium/package.nix b/pkgs/by-name/li/libcaesium/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +

does nix-update-script handle updating a Cargo.lock?
