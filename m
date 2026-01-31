From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: move qt6 applications to by-name, part 2
Date: Sat, 31 Jan 2026 22:51:31 +0000
Message-ID: <485734.rc2750141414@nixpkgs.nixlore.dev>
In-Reply-To: <485734.patch.1619cf00fd62@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev> <485734.patch.1619cf00fd62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734#discussion_r2750141414
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmasterpassword/package.nix b/pkgs/by-name/qm/qmasterpassword/package.nix
> @@ -71,8 +67,8 @@ stdenv.mkDerivation rec {
>  
>    passthru = {
>      tests.version = testers.testVersion {
> -      package = qMasterPassword;
> -      version = "v${version}";
> +      package = finalAttrs.finalPackage;

Rebuilds are from this change
