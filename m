From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buck2-change-detector: init at 0-unstable-2026-03-11
Date: Fri, 29 May 2026 20:48:20 +0000
Message-ID: <499214.rc3326847739@nixpkgs.nixlore.dev>
In-Reply-To: <499214.patch.62c03b1e94b5@nixpkgs.nixlore.dev>
References: <499214@nixpkgs.nixlore.dev> <499214.patch.62c03b1e94b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499214#discussion_r3326847739
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buck2-change-detector/package.nix b/pkgs/by-name/bu/buck2-change-detector/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +let
> +  rev = "035d6e9695016b79b0a237d00d97bd98c4396aff";
> +  rust-shed-hash = "sha256-O6ez+gQqFRtOEoYWn+HQm0/gXmi5BOvQy03Ck5dKL68=";
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "buck2-change-detector";
> +  version = "0-unstable-2026-03-11";
> +

```suggestion
  __structuredAttrs = true;
  
```
