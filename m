From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Mon, 18 May 2026 10:22:20 +0000
Message-ID: <453557.rc3258108613@nixpkgs.nixlore.dev>
In-Reply-To: <453557.rc2649832387@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.rc2649832387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3258108613
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/account-utils/package.nix b/pkgs/by-name/ac/account-utils/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    hash = "sha256-PhyeZ4yioTMC7Q7wL5K5T74McKjmLqg8A5O5E3mhLgc=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    cmake

This appears unresolved.
