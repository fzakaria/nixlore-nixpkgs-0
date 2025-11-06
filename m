From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.bloodyad: 2.1.21 -> 2.5.0 (includes fixes to dependencies)
Date: Thu, 06 Nov 2025 22:31:05 +0000
Message-ID: <457902.rc2501066553@nixpkgs.nixlore.dev>
In-Reply-To: <457902.patch.d7547e781eda@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev> <457902.patch.d7547e781eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902#discussion_r2501066553
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bloodyad/default.nix b/pkgs/development/python-modules/bloodyad/default.nix
> @@ -21,31 +22,35 @@
> [...]
> +
>    dependencies = [
>      asn1crypto
> +    badldap
>      cryptography
>      dnspython
>      kerbad
> -    msldap-bad

Rename should be in the relevant commit.
