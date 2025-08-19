From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-nerdy: init at 0.0.8
Date: Tue, 19 Aug 2025 07:28:48 +0000
Message-ID: <434862.rc2284377715@nixpkgs.nixlore.dev>
In-Reply-To: <434862.patch.afdb7f1ebf42@nixpkgs.nixlore.dev>
References: <434862@nixpkgs.nixlore.dev> <434862.patch.afdb7f1ebf42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434862#discussion_r2284377715
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-nerdy/package.nix b/pkgs/by-name/ro/rofi-nerdy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock

yup, exactly right
