From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sun, 02 Nov 2025 09:17:37 +0000
Message-ID: <455919.rc2484363032@nixpkgs.nixlore.dev>
In-Reply-To: <455919.rc2483827868@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.rc2483827868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2484363032
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -27,6 +31,21 @@ stdenv.mkDerivation rec {
>      hash = "sha256-4b0H3ZioiXFc4KCeQReobwQZJBl6Ep2/8JlRIwvq/hQ=";
>    };
>  
> +  patches = [
> +    ./clap-option.diff

OK. It is still rather required that you put a link to the upstream PR, and explaining briefly what it is, and more important: why the patch won't apply.
