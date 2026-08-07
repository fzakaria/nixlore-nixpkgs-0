From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptvnator: init at 0.22.0
Date: Fri, 07 Aug 2026 02:46:12 +0000
Message-ID: <540929.rc3733081938@nixpkgs.nixlore.dev>
In-Reply-To: <540929.rc3722240097@nixpkgs.nixlore.dev>
References: <540929@nixpkgs.nixlore.dev> <540929.rc3722240097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540929#discussion_r3733081938
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  jq,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "iptvnator";
> +  version = "0.22.0";
> +
> +  electron = electron_41;

Good point — removed the `electron = electron_41;` alias so `version` and `src` are now adjacent, keeping the `src` and `pnpmDeps` hashes together in one hunk.
