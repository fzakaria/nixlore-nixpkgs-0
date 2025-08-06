From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunsetr: init at 0.6.1
Date: Wed, 06 Aug 2025 22:46:12 +0000
Message-ID: <428580.rc2258466653@nixpkgs.nixlore.dev>
In-Reply-To: <428580.patch.1eb0e955b5fa@nixpkgs.nixlore.dev>
References: <428580@nixpkgs.nixlore.dev> <428580.patch.1eb0e955b5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428580#discussion_r2258466653
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunsetr/package.nix b/pkgs/by-name/su/sunsetr/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "psi4j";
> +    repo = "sunsetr";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-kFIfNVA1UJrle/5udi8+9uDgq9fArUdudM/v8QpGuaM=";
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;

have you asked upstream to include a lockfile?
