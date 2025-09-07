From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sun, 07 Sep 2025 14:34:27 +0000
Message-ID: <440950.rc2328710286@nixpkgs.nixlore.dev>
In-Reply-To: <440950.rc2328706545@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.rc2328706545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2328710286
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-initial-setup/package.nix b/pkgs/by-name/co/cosmic-initial-setup/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "cosmic-initial-setup";
> +    rev = "fb6b147a847cbfc732b292034fd5f91e6246ddc2";
> +    hash = "sha256-bw6WOha3RCc4iNANId3YkNPMpGXxpWZPb/cQf6foAPE=";
> +  };
> +
> +  cargoHash = "sha256-Q0shfFWRXc7zeHMP+Ruy5u3hW6daP3e7eGOz2OcUhxU=";
> +
> +  # Disable cargo-auditable to work around a build failure.

Done.
