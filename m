From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Wed, 28 Jan 2026 12:31:37 +0000
Message-ID: <484655.rc2736425585@nixpkgs.nixlore.dev>
In-Reply-To: <484655.patch.9aa7cc01ab61@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.patch.9aa7cc01ab61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2736425585
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
> @@ -6,7 +6,7 @@
>    curly,
>    fmt,
>    bos,
> -  cmdliner,
> +  cmdliner_1,

There is a approved PR to update cmdliner to 2.0: https://github.com/tarides/dune-release/pull/512
Not sure if you want to pull in that patch instead
