From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sun, 14 Sep 2025 22:30:08 +0000
Message-ID: <427944.rc2347616171@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2347616171
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/aqlprofile/default.nix b/pkgs/development/rocm-modules/6/aqlprofile/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "aqlprofile";
> +  version = "6.4.3";
> +
> +  src = fetchFromGitHub {
> +    # TODO: Will move to rocm-systems repo and have proper tags in 7.x
> +    # pinned to arbitrary working commit for now

Looks like there are recent tags on the `aqlprofile` repo now.
