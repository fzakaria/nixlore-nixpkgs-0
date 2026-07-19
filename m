From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.fraq: add missing deps
Date: Sun, 19 Jul 2026 09:45:38 +0000
Message-ID: <542774.rc3610316869@nixpkgs.nixlore.dev>
In-Reply-To: <542774.rc3606704222@nixpkgs.nixlore.dev>
References: <542774@nixpkgs.nixlore.dev> <542774.rc3606704222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542774#discussion_r3610316869
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1248,6 +1249,10 @@ let
>      ];
>      flowWorkspace = [ pkgs.zlib.dev ];
>      frailtyMMpen = [ pkgs.gsl ];
> +    fraq = with pkgs; [
> +      zlib.dev
> +      zstd.dev

Yes, may as well clean all that up.
