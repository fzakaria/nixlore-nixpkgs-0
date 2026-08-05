From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mkSignedPackages: init
Date: Wed, 05 Aug 2026 22:21:14 +0000
Message-ID: <549373.rc3724482909@nixpkgs.nixlore.dev>
In-Reply-To: <549373.patch.452def585735@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev> <549373.patch.452def585735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373#discussion_r3724482909
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/signed-packages/by-name/fw/fwupd-efi-signed/package.nix b/pkgs/misc/signed-packages/by-name/fw/fwupd-efi-signed/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  stdenvNoCC,
> +  lndir,
> +  authenticodeCheckHook,
> +  fwupd-efi,
> +  autopen,
> +  uefiSigningKey,
> +  uefiCertificate,

Ideally this would be a single argument to the derivation (as they should be kept consistent with each other). This applies to the whole call-stack.
