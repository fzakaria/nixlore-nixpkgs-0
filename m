From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Tue, 05 Aug 2025 23:19:17 +0000
Message-ID: <430848.rc2255523509@nixpkgs.nixlore.dev>
In-Reply-To: <430848.rc2253920124@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev> <430848.rc2253920124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#discussion_r2255523509
X-GitHub-Login: jfly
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

(I'm not a maintainer of any of this code. Just a drive by commenter)

> It is also a very common pattern in `ocamlPackages`.

I personally find this to be the best guideline. If there isn't a clear rule/guideline, then try to be consistent with the nearby code. Let's instead spend humanity's time on building linters.

That said, I'm having trouble convincing myself that `let pname = ...` is a common pattern in `pkgs/development/ocaml-modules/` (not gonna share the unsound grepping I did to try to test this). Perhaps I'm misunderstanding what we're talking about here.
