From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnutar: enable strictDeps, cleanup
Date: Wed, 25 Mar 2026 07:00:44 +0000
Message-ID: <503199.rc2986209200@nixpkgs.nixlore.dev>
In-Reply-To: <503199.patch.0fbb9827f2ed@nixpkgs.nixlore.dev>
References: <503199@nixpkgs.nixlore.dev> <503199.patch.0fbb9827f2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503199#discussion_r2986209200
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
> @@ -76,14 +77,11 @@ stdenv.mkDerivation rec {
>        pipes), it can even access remote devices or files (as
>        archives).
>      '';
> -    homepage = "https://www.gnu.org/software/tar/";
> -
> +    homepage = "https://www.gnu.org/software/tar";

Without the trailing slash in the URL the browser and server must do/handle two requests instead of one.
