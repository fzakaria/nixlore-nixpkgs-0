From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Thu, 29 Jan 2026 16:48:27 +0000
Message-ID: <484655.c3818932166@nixpkgs.nixlore.dev>
In-Reply-To: <484655@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#issuecomment-3818932166
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> instead of `{ cmdliner_1 }:` in package definitions, do `xxx = callPackage .../ { cmdliner = cmdliner_1; }` at call site

Done, for those packages that only accept one version of `cmdliner` as argument.
