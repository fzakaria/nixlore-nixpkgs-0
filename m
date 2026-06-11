From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.4.0
Date: Thu, 11 Jun 2026 13:03:05 +0000
Message-ID: <526979.rc3396062911@nixpkgs.nixlore.dev>
In-Reply-To: <526979.rc3383811517@nixpkgs.nixlore.dev>
References: <526979@nixpkgs.nixlore.dev> <526979.rc3383811517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526979#discussion_r3396062911
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12476,6 +12478,16 @@ self: super: with self; {
>  
>    peewee-migrate = callPackage ../development/python-modules/peewee-migrate { };
>  
> +  peewee4 = self.peewee.overrideAttrs rec {

I switched to `peewee_4 = callPackage` and followed how django and others did the versioning by adding a `peewee/4.nix`, hope that is okay.
