From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: init at 24.1.10
Date: Sun, 02 Nov 2025 15:18:41 +0000
Message-ID: <453532.rc2484863271@nixpkgs.nixlore.dev>
In-Reply-To: <453532.rc2469488406@nixpkgs.nixlore.dev>
References: <453532@nixpkgs.nixlore.dev> <453532.rc2469488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453532#discussion_r2484863271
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

ok there is now also a snapshot for the newer version
