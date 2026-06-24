From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Wed, 24 Jun 2026 09:06:14 +0000
Message-ID: <534051.c4787629564@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4787629564
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you are removing files from dune's install layout be sure to remove them from the dune-package files or else downstream (package foo) deps will not work correctly. (We could probably add a test for this somewhere).

For dune specifically, i think maybe we should be adding stanzas in dune/dune-project instead of removing them? to suppress -bin-annot flag from being generated https://github.com/search?q=repo%3Aocaml%2Fdune+-bin-annot&type=code
