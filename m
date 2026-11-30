From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Mon, 30 Nov 2026 12:42:26 +0000
Message-ID: <589464.rc4739313612@nixpkgs.nixlore.dev>
In-Reply-To: <589464.rc4738446541@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.rc4738446541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4739313612
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sparta-solver/default.nix b/pkgs/development/python-modules/sparta-solver/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  build-system = [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    apple-sdk_15
> +  ];

I changed it to `apple-sdk`, will see tomorrow morning if darwin build succeeds with nixpkgs-review-gha.
