From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat(kde): introduce Plasma6 styling plugin `Klassy`
Date: Wed, 27 Aug 2025 03:26:13 +0000
Message-ID: <426928.rc2302744328@nixpkgs.nixlore.dev>
In-Reply-To: <426928.rc2217809979@nixpkgs.nixlore.dev>
References: <426928@nixpkgs.nixlore.dev> <426928.rc2217809979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426928#discussion_r2302744328
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/klassy/package.nix b/pkgs/kde/plasma/klassy/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "klassy";
> +  version = "6.4.breeze6.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "paulmcauley";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0hrr8kg988qzpk8mccc8kk9lah9b89wx0h47s1981wvb9bci5dpr";

@rageblob Run `nix-hash --to-sri --type sha256 0hrr8kg988qzpk8mccc8kk9lah9b89wx0h47s1981wvb9bci5dpr` to get the SRI hash.
