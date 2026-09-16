From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.letsencrypt:_1.1.0_=E2=86=92_2.1.?= =?utf-8?q?0?=
Date: Wed, 16 Sep 2026 11:49:26 +0000
Message-ID: <563329.rc4025649485@nixpkgs.nixlore.dev>
In-Reply-To: <563329.rc4025549622@nixpkgs.nixlore.dev>
References: <563329@nixpkgs.nixlore.dev> <563329.rc4025549622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563329#discussion_r4025649485
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/jws/default.nix b/pkgs/development/ocaml-modules/jws/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  doCheck = true;
> +  checkInputs = [
> +    mirage-crypto-rng
> +    ounit2
> +    x509
> +  ];
> +
> +  meta = {

no but new packages needs to have at least one (i'm assuming you will be the one)
