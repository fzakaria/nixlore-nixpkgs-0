From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: install man pages
Date: Mon, 01 Sep 2025 11:33:35 +0000
Message-ID: <439147.rc2313706616@nixpkgs.nixlore.dev>
In-Reply-To: <439147.rc2313701015@nixpkgs.nixlore.dev>
References: <439147@nixpkgs.nixlore.dev> <439147.rc2313701015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439147#discussion_r2313706616
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
> @@ -111,6 +117,7 @@ stdenv.mkDerivation rec {
>      # docs
>      install -D -m0644 docs/refind/* $out/share/refind/docs/html/
>      install -D -m0644 docs/Styles/* $out/share/refind/docs/Styles/
> +    install -D -m0644 docs/man/*.8 $man/share/man/man8/

Thanks!
