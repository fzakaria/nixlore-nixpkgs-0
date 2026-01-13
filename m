From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rauthy: init at 0.33.4
Date: Tue, 13 Jan 2026 20:46:44 +0000
Message-ID: <479769.rc2688072691@nixpkgs.nixlore.dev>
In-Reply-To: <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
References: <479769@nixpkgs.nixlore.dev> <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479769#discussion_r2688072691
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    nativeBuildInputs = [
> +      wasm-pack
> +      wasm-bindgen-cli_0_2_106
> +      binaryen
> +      lld
> +    ];
> +
> +    doCheck = false;

Please add a comment why checks are disabled. Even better would be to just exlude specific tests that fail.
