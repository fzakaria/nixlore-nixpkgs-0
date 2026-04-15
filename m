From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Release 25.11] dolibarr: mark as insecure
Date: Wed, 15 Apr 2026 23:21:35 +0000
Message-ID: <510438.rc3089957464@nixpkgs.nixlore.dev>
In-Reply-To: <510438.patch.33408fa0b397@nixpkgs.nixlore.dev>
References: <510438@nixpkgs.nixlore.dev> <510438.patch.33408fa0b397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510438#discussion_r3089957464
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
> @@ -46,5 +46,12 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://dolibarr.org/";
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [ GaetanLepage ];
> +  }
> +  // lib.versionOlder {

What's this?
