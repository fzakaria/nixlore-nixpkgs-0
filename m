From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 21:15:33 +0000
Message-ID: <547493.rc3693410856@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3692520628@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3692520628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3693410856
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-kjn/package.nix b/pkgs/by-name/ke/kenjutu-kjn/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  makeBinaryWrapper,
> +  openssl,
> +  rustPlatform,
> +  versionCheckHook,
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +rustPlatform.buildRustPackage {

For the sake of making this go smooth and reducing review cycles: would you add this even if it is _not_ used?
