From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vecstore: init at 0.1.0-unstable-2026-09-01
Date: Sun, 16 Aug 2026 08:08:18 +0000
Message-ID: <454087.rc3791296116@nixpkgs.nixlore.dev>
In-Reply-To: <454087.patch.d3a89ecd8ef7@nixpkgs.nixlore.dev>
References: <454087@nixpkgs.nixlore.dev> <454087.patch.d3a89ecd8ef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454087#discussion_r3791296116
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vecstore/package.nix b/pkgs/by-name/ve/vecstore/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pkg-config
> +    protobuf
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];

I'm not sure if this is still needed.
