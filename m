From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 1.11.3-19358
Date: Mon, 18 Aug 2025 09:56:32 +0000
Message-ID: <427676.rc2281910601@nixpkgs.nixlore.dev>
In-Reply-To: <427676.patch.0574164fcd9c@nixpkgs.nixlore.dev>
References: <427676@nixpkgs.nixlore.dev> <427676.patch.0574164fcd9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427676#discussion_r2281910601
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  _7zz,
> +}:
> +let
> +  inherit (stdenvNoCC.hostPlatform) system;
> +  version = "1.11.3";
> +  sources = {
> +    aarch64-darwin = fetchurl {
> +      url = "https://cdn-updates.orbstack.dev/arm64/OrbStack_v1.11.3_19358_arm64.dmg";

How about we also include 19358 in the version number?

Example:
https://github.com/NixOS/nixpkgs/blob/cbf09193588e6ba8dac0eea2e7db9b1c4e51b74b/pkgs/by-name/we/wechat/package.nix#L30-L42
