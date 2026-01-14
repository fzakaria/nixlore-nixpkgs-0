From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rauthy: init at 0.33.4
Date: Wed, 14 Jan 2026 12:31:43 +0000
Message-ID: <479769.rc2690251511@nixpkgs.nixlore.dev>
In-Reply-To: <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
References: <479769@nixpkgs.nixlore.dev> <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479769#discussion_r2690251511
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +      writableTmpDirAsHomeHook
> +      wasm-pack
> +      wasm-bindgen-cli_0_2_106
> +      binaryen
> +      lld
> +    ];
> +
> +    # Skip checks here; they will run in the main package.

I know what you meant, but technically it's disabled there too.
