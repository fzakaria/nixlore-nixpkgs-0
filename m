From: "MaximilianCF" <MaximilianCF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Tue, 11 Nov 2025 19:59:36 +0000
Message-ID: <459872.rc2515563572@nixpkgs.nixlore.dev>
In-Reply-To: <459872.rc2515559996@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev> <459872.rc2515559996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#discussion_r2515563572
X-GitHub-Login: MaximilianCF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rovium/package.nix b/pkgs/by-name/ro/rovium/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    nss
> +    libxkbfile
> +    libsecret
> +  ];
> +
> +  autoPatchelfIgnoreMissingDeps = [
> +    "libc.musl-x86_64.so.1"
> +  ];

Sorry....course I can.
