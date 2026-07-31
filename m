From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 12:53:57 +0000
Message-ID: <547493.rc3690545821@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3690110998@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3690110998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3690545821
X-GitHub-Login: daneov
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

Are you asking me to move the flag or to add it? This flag is already present a few lines down.
