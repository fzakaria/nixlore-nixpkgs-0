From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensoldat: unstable-2022-07-02 -> unstable-2024-04-21
Date: Fri, 17 Oct 2025 14:58:14 +0000
Message-ID: <452334.rc2440308319@nixpkgs.nixlore.dev>
In-Reply-To: <452334.patch.eb9864bdd0ff@nixpkgs.nixlore.dev>
References: <452334@nixpkgs.nixlore.dev> <452334.patch.eb9864bdd0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452334#discussion_r2440308319
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensoldat/package.nix b/pkgs/by-name/op/opensoldat/package.nix
> @@ -84,20 +94,35 @@ stdenv.mkDerivation rec {
> [...]
> +      name = "stb-bump-cmake.patch";
> +      url = "https://github.com/opensoldat/opensoldat/pull/171/commits/6d619849af70ad8b35dad6d51e656ac45165d4c3.patch";
> +      hash = "sha256-0WKWLuhoN4vo6gysvARzZooofQ+UIRKh7fG7/PoCB+E=";
> +    })
> +    (fetchpatch {
> +      # https://github.com/opensoldat/opensoldat/pull/172
> +      name = "gns-condition.patch";
> +      url = "https://github.com/opensoldat/opensoldat/pull/172/commits/a19e33c0c950b7c538439334427f8e75011a0d88.patch";

```suggestion
      url = "https://github.com/opensoldat/opensoldat/commit/a19e33c0c950b7c538439334427f8e75011a0d88.patch";
```
