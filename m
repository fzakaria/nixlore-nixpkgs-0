From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Tue, 05 Aug 2025 15:28:48 +0000
Message-ID: <430848.rc2254698509@nixpkgs.nixlore.dev>
In-Reply-To: <430848.rc2253920124@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev> <430848.rc2253920124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#discussion_r2254698509
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
> @@ -16,21 +16,17 @@
>    lwtSupport ? true,
>    cmdlinerSupport ? true,
>  }:
> -let
> -  pname = "logs";
> -  webpage = "https://erratique.ch/software/${pname}";
> -in

There is a possibility that I was going to pair with someone @ Nov Thaiger Sprint on adding the fix point for `finalAttrs` to both `buildDunePackage` & `buildTopkg` where this would come up (which I am already thinking about)… but the link you posted is also pointing at avoiding `pname` which this variable was called. I mean you could hardcode the name with a different variable name, but I don’t see it being in a variable helping much versus just typing it out in the URL twice… or in just typing the URL twice by proxy of what that linked issue is referring to.
