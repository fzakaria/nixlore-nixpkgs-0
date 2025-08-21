From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Thu, 21 Aug 2025 10:00:02 +0000
Message-ID: <433695.rc2290546369@nixpkgs.nixlore.dev>
In-Reply-To: <433695.rc2278789807@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.rc2278789807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2290546369
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -1,256 +1,44 @@
> [...]
> -      jobs = forAllSystems (
> -        system:
> -        import ./pkgs/top-level/release.nix {
> -          nixpkgs = self;
> -          inherit system;
> -        }
> -      );
> +      imports = {

Renamed to `directories`.
