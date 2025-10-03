From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordlicht: init at 0.4.5
Date: Fri, 03 Oct 2025 10:14:41 +0000
Message-ID: <448121.rc2401449781@nixpkgs.nixlore.dev>
In-Reply-To: <448121.rc2400623676@nixpkgs.nixlore.dev>
References: <448121@nixpkgs.nixlore.dev> <448121.rc2400623676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448121#discussion_r2401449781
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordlicht/package.nix b/pkgs/by-name/no/nordlicht/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "nordlicht";
> +  version = "0.4.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "nordlicht";
> +    repo = "nordlicht";
> +    rev = "v${finalAttrs.version}";

resolved in 4b62c8ee161a1794e337cd424b8be0716cf9885f
