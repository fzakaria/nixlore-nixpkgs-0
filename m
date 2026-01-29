From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Thu, 29 Jan 2026 13:01:30 +0000
Message-ID: <484655.c3817553360@nixpkgs.nixlore.dev>
In-Reply-To: <484655@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#issuecomment-3817553360
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

small nit, i somehow think it'd be better to cmdliner version in the toplevel file, as in:

instead of `{ cmdliner_1 }:` in package definitions, do `xxx = callPackage .../ { cmdliner = cmdliner_1; }` at call site

this way if downstream users already have existing overrides (well i'm purely speking on my pov cause i do have quite a few of those lol), those would still work

otherwise i'm good with the patch as is
