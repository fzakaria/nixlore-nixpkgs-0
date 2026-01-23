From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: update version to latest release 1.75.1 -> 1.76.0
Date: Fri, 23 Jan 2026 15:34:09 +0000
Message-ID: <482387.rc2721720434@nixpkgs.nixlore.dev>
In-Reply-To: <482387.rc2714357234@nixpkgs.nixlore.dev>
References: <482387@nixpkgs.nixlore.dev> <482387.rc2714357234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482387#discussion_r2721720434
X-GitHub-Login: Hythera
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

I don't think it's really necessary to call them `python3Packages` instead of `pythonPackages`, since it is just a comment, but it's fine either way.
