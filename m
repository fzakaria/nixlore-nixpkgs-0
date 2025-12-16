From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywal16: fix missing dependency; allow build with backends
Date: Tue, 16 Dec 2025 09:04:13 +0000
Message-ID: <470945.rc2622405772@nixpkgs.nixlore.dev>
In-Reply-To: <470945.rc2622087871@nixpkgs.nixlore.dev>
References: <470945@nixpkgs.nixlore.dev> <470945.rc2622087871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470945#discussion_r2622405772
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
> @@ -43,11 +62,13 @@ python3.pkgs.buildPythonApplication rec {
>      colorz = [ colorz ];
>      fast-colorthief = [ fast-colorthief ];
>      haishoku = [ haishoku ];
> +    modern_colorthief = [ modern-colorthief ];
>      all = [
>        colorthief
>        colorz
> -      ast-colorthief

No, it doesn't. Because of lazy eval i think
