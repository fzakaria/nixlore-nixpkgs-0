From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 22:16:23 +0000
Message-ID: <547493.rc3693672268@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3690110998@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3690110998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3693672268
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-kjn/package.nix b/pkgs/by-name/ke/kenjutu-kjn/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  openssl,
> +  rustPlatform,
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "kenjutu-kjn";
> +  version = "0.2.4";

Sorry, I just missed it.
