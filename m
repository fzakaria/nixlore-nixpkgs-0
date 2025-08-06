From: "DoctorDalek1963" <DoctorDalek1963@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunsetr: init at 0.6.1
Date: Wed, 06 Aug 2025 23:00:41 +0000
Message-ID: <428580.rc2258484385@nixpkgs.nixlore.dev>
In-Reply-To: <428580.rc2258466653@nixpkgs.nixlore.dev>
References: <428580@nixpkgs.nixlore.dev> <428580.rc2258466653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428580#discussion_r2258484385
X-GitHub-Login: DoctorDalek1963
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

There's currently a draft PR to add a flake, which also includes a lockfile upstream, so I've asked on that thread
