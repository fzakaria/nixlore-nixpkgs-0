From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.10.0 -> 2.12.0
Date: Sat, 31 Oct 2026 01:26:44 +0000
Message-ID: <580569.rc4429798749@nixpkgs.nixlore.dev>
In-Reply-To: <580569.rc4419382815@nixpkgs.nixlore.dev>
References: <580569@nixpkgs.nixlore.dev> <580569.rc4419382815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580569#discussion_r4429798749
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -1,11 +1,17 @@
>  {
>    lib,
> -  buildNpmPackage,
> +  stdenv,
> +  fetchPnpmDeps,
> +  pnpm_12,
> +  pnpmConfigHook,
> +  cloudflared,

Not sure why it "was needed so that NixOS test passes". The new check does not address any test failure, for what I see.
