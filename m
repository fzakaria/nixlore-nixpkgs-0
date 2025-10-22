From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Wed, 22 Oct 2025 17:48:29 +0000
Message-ID: <450469.rc2452863712@nixpkgs.nixlore.dev>
In-Reply-To: <450469.rc2446473263@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.rc2446473263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r2452863712
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  stdenv,
> +}:
> +let
> +  pname = "within";
> +  version = "1.1.4";
> +  homepage = "https://github.com/sjmulder/within";
> +in
> +stdenv.mkDerivation {

yes, using `pname` when it's constant is discouraged.
didn't catch that `sha256` somehow 😅
you can resolve this conversation
