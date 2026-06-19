From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirge: init at 0.7.7
Date: Fri, 19 Jun 2026 11:30:30 +0000
Message-ID: <533149.rc3442161215@nixpkgs.nixlore.dev>
In-Reply-To: <533149.rc3442100686@nixpkgs.nixlore.dev>
References: <533149@nixpkgs.nixlore.dev> <533149.rc3442100686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533149#discussion_r3442161215
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dirge/package.nix b/pkgs/by-name/di/dirge/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [
> +    sqlite
> +  ];
> +
> +  RUSTFLAGS = "-C linker=${gcc}/bin/gcc";
> +
> +  doCheck = false;

without both doesn't build
