From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Wed, 17 Dec 2025 14:28:42 +0000
Message-ID: <449089.rc2627291413@nixpkgs.nixlore.dev>
In-Reply-To: <449089.patch.dacad2e9187b@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.patch.dacad2e9187b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2627291413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/ausaxs/package.nix b/pkgs/by-name/au/ausaxs/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    cmake
> +    doxygen
> +    python3
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    curlMinimal

I think that curl is just for bootstrapping and fetchers. We should probably just use curl, to also have proper compression support
