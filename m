From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.uring:_2.7.0_=E2=86=92_2.15.0;_oc?= =?utf-8?q?amlPackages.eio:_1.3_=E2=86=92_1.4?=
Date: Tue, 28 Jul 2026 04:51:16 +0000
Message-ID: <524459.c5100101058@nixpkgs.nixlore.dev>
In-Reply-To: <524459@nixpkgs.nixlore.dev>
References: <524459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524459#issuecomment-5100101058
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marijanp for OCaml-in-Nixpkgs reasons, `nativeBuildInputs` isn’t gonna work since dune will need access to to the library to build. At least the input isn’t propogated, but I can’t really be looking into these systems right now for this dependency. We could try to clean up references in a fixup phase, but that’s better looked at up the chain in `buildDunePackage`.
