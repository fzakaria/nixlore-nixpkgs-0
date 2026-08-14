From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl.tclRequiresCheckHook: refer to tclsh by absolute path
Date: Fri, 14 Aug 2026 15:29:37 +0000
Message-ID: <527901.rc3785102500@nixpkgs.nixlore.dev>
In-Reply-To: <527901.rc3749966753@nixpkgs.nixlore.dev>
References: <527901@nixpkgs.nixlore.dev> <527901.rc3749966753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527901#discussion_r3785102500
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -149,6 +149,9 @@ let
>          makeSetupHook {
>            name = "tcl-requires-check-hook";
>            propagatedBuildInputs = [ buildPackages.makeBinaryWrapper ];
> +          substitutions = {
> +            tclsh = "${baseInterp}/bin/tclsh";

Done
