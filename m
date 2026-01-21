From: "watwea-nominal" <watwea-nominal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: update version to latest release 1.75.1 -> 1.76.0
Date: Wed, 21 Jan 2026 21:11:50 +0000
Message-ID: <482387.rc2714357234@nixpkgs.nixlore.dev>
In-Reply-To: <482387.patch.76937a68edf3@nixpkgs.nixlore.dev>
References: <482387@nixpkgs.nixlore.dev> <482387.patch.76937a68edf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482387#discussion_r2714357234
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
> @@ -26,13 +26,13 @@
> [...]
> -  # pythonPackages.grpcio-tools
> +  # python3Packages.grpcio
> +  # python3Packages.grpcio-channelz
> +  # python3Packages.grpcio-health-checking
> +  # python3Packages.grpcio-reflection
> +  # python3Packages.grpcio-status
> +  # python3Packages.grpcio-testing
> +  # python3Packages.grpcio-tools

Note that these packages are already on 1.76.0 which means they are out of sync with the main grpc and grpc_cli packages
