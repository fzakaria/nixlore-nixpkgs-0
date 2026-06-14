From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobby: init at 50.0.2
Date: Sun, 14 Jun 2026 15:27:54 +0000
Message-ID: <530420.rc3409772660@nixpkgs.nixlore.dev>
In-Reply-To: <530420.rc3409413471@nixpkgs.nixlore.dev>
References: <530420@nixpkgs.nixlore.dev> <530420.rc3409413471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530420#discussion_r3409772660
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bobby/package.nix b/pkgs/by-name/bo/bobby/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bobby";
> +  version = "50.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "hbons";
> +    repo = finalAttrs.pname;

resolved in 6bc9fb6fe59acb74f554a4cfcb410b55d55dbc85
