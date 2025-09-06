From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpgme2: init at 2.0.1; gpgmepp, gpgmepy: init at 2.0.0
Date: Sat, 06 Sep 2025 14:14:45 +0000
Message-ID: <434821.rc2327509067@nixpkgs.nixlore.dev>
In-Reply-To: <434821.rc2327455903@nixpkgs.nixlore.dev>
References: <434821@nixpkgs.nixlore.dev> <434821.rc2327455903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434821#discussion_r2327509067
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpgmepy/default.nix b/pkgs/development/python-modules/gpgmepy/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  stdenv,
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gpgmepy";
> +  version = "2.0.0";
> +  format = "other";

Great catch, @qzylinra, this is a remnant from one of the previous approaches I took to build gpgmepy and isn't needed.
