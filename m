From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] millisecond: init at 0.2.0
Date: Tue, 04 Nov 2025 22:53:37 +0000
Message-ID: <458519.rc2492254600@nixpkgs.nixlore.dev>
In-Reply-To: <458519.patch.ab2f82d14e6a@nixpkgs.nixlore.dev>
References: <458519@nixpkgs.nixlore.dev> <458519.patch.ab2f82d14e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458519#discussion_r2492254600
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millisecond/package.nix b/pkgs/by-name/mi/millisecond/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    gobject-introspection
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/gaheldev/Millisecond";
> +    description = "Optimize your Linux system for low latency audio";
> +    mainProgram = "millisecond";
> +    license = lib.licenses.gpl3;

`lib.licenses.gpl3` is deprecated, please update to `lib.licenses.gpl3Plus`, which is the license used by the project
