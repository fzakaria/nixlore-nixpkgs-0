From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcl2690dwlpr: init at 4.0.0-1
Date: Sun, 07 Jun 2026 12:06:20 +0000
Message-ID: <529049.rc3369304983@nixpkgs.nixlore.dev>
In-Reply-To: <529049.patch.506f49ca2a19@nixpkgs.nixlore.dev>
References: <529049@nixpkgs.nixlore.dev> <529049.patch.506f49ca2a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529049#discussion_r3369304983
X-GitHub-Login: tomasriveral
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

Does this source works also works for x86_64 ? as the link says "i386"
