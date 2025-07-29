From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caesium-image-compressor: init at 2.8.5
Date: Tue, 29 Jul 2025 14:46:56 +0000
Message-ID: <429347.rc2240110267@nixpkgs.nixlore.dev>
In-Reply-To: <429347.rc2239865979@nixpkgs.nixlore.dev>
References: <429347@nixpkgs.nixlore.dev> <429347.rc2239865979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429347#discussion_r2240110267
X-GitHub-Login: ethancedwards8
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

Oh, hm. Good question. Probably not. Yet another reason to file an issue upstream.
