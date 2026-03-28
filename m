From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 25 -> 27
Date: Sat, 28 Mar 2026 13:04:40 +0000
Message-ID: <503803.rc3004810775@nixpkgs.nixlore.dev>
In-Reply-To: <503803.patch.4c6f13b25944@nixpkgs.nixlore.dev>
References: <503803@nixpkgs.nixlore.dev> <503803.patch.4c6f13b25944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503803#discussion_r3004810775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -23,29 +24,48 @@
> [...]
>    nix-update-script,
> +  unzip,
>    enableSystemdResolved ? true,
>  }:
> -
> +let
> +  # Derived from subprojects/fmt.wrap
> +  libfmt = fetchFromGitHub {

Why not add that as a real package?
