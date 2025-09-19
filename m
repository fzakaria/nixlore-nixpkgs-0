From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whdd: init at 3.1
Date: Fri, 19 Sep 2025 18:25:42 +0000
Message-ID: <444288.rc2364037830@nixpkgs.nixlore.dev>
In-Reply-To: <444288.rc2363859606@nixpkgs.nixlore.dev>
References: <444288@nixpkgs.nixlore.dev> <444288.rc2363859606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444288#discussion_r2364037830
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whdd/package.nix b/pkgs/by-name/wh/whdd/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ncurses
> +  ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  enableParallelBuilding = true;
> +  strictDeps = true;
> +
> +  installFlags = [ "DESTDIR=${placeholder "out"}" ];

Thank you for pointing this out!

I must admit that I only tested the binary with a couple of scans, so I didn't realize there was a call to `smartctl`.
