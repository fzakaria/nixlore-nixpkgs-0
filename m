From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 05 Oct 2025 12:38:35 +0000
Message-ID: <438127.rc2404465304@nixpkgs.nixlore.dev>
In-Reply-To: <438127.patch.012c5ad0e6ed@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.patch.012c5ad0e6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2404465304
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqm-scripts/package.nix b/pkgs/by-name/sq/sqm-scripts/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +pkgs.stdenv.mkDerivation (finalAttrs: {
> +  pname = "sqm-scripts";
> +  version = "1.6.0";
> +  src = pkgs.fetchFromGitHub {
> +    owner = "tohojo";
> +    repo = "sqm-scripts";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
