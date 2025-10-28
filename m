From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: init at 24.1.10
Date: Tue, 28 Oct 2025 13:25:48 +0000
Message-ID: <453532.rc2469569914@nixpkgs.nixlore.dev>
In-Reply-To: <453532.rc2469488406@nixpkgs.nixlore.dev>
References: <453532@nixpkgs.nixlore.dev> <453532.rc2469488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453532#discussion_r2469569914
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  makeDesktopItem,
> +  copyDesktopItems,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "ltspice";
> +  version = "24.1.10";
> +  src = fetchurl {
> +    url = "https://ltspice.analog.com/software/LTspice64.msi";

turns out the version from archive.org is outdated, but i don't think it makes any difference as the only change was some model updates.
