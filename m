From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcl2690dwlpr: init at 4.0.0-1
Date: Wed, 24 Jun 2026 17:11:17 +0000
Message-ID: <529049.rc3468930777@nixpkgs.nixlore.dev>
In-Reply-To: <529049.patch.506f49ca2a19@nixpkgs.nixlore.dev>
References: <529049@nixpkgs.nixlore.dev> <529049.patch.506f49ca2a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529049#discussion_r3468930777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcl2690dwlpr/package.nix b/pkgs/by-name/mf/mfcl2690dwlpr/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  dontUnpack = true;
> +  dontPatchELF = true;
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  installPhase = ''
> +    dpkg-deb -x $src $out

This should go into unpackPhase or unpackCmd.
