From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcl2690dwlpr: init at 4.0.0-1
Date: Sun, 07 Jun 2026 15:41:18 +0000
Message-ID: <529049.rc3369619121@nixpkgs.nixlore.dev>
In-Reply-To: <529049.rc3369304983@nixpkgs.nixlore.dev>
References: <529049@nixpkgs.nixlore.dev> <529049.rc3369304983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529049#discussion_r3369619121
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcl2690dwlpr/package.nix b/pkgs/by-name/mf/mfcl2690dwlpr/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mfcl2690dwlpr";
> +  version = "4.0.0-1";
> +
> +  src = fetchurl {
> +    url = "https://download.brother.com/welcome/dlf105065/mfcl2690dwpdrv-${finalAttrs.version}.i386.deb";

Yes it does Brother labels all their deb packages this way I did ensure that it includes both 64 bit and 32 bits binaries and both are patched appropriately
