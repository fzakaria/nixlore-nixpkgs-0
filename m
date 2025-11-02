From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix darwin env regression by disabling singleBinary
Date: Sun, 02 Nov 2025 14:36:59 +0000
Message-ID: <457703.c3478011637@nixpkgs.nixlore.dev>
In-Reply-To: <457703@nixpkgs.nixlore.dev>
References: <457703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457703#issuecomment-3478011637
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed I have more testing to do, and the patch is not ready yet (because I need to fix trivial conflict, and also because I need to generate the diff for the files included in the release tarball but not in the repo).

However I would like to gauge whether this patch is generally warranted to backport before I put in some more effort. Overall it’s somewhat minor but rather confusing as a user since one feels a bit gaslight by `env` saying a var is present when in fact `env` itself is adding it. It was also the source of at least one test-related build failure in Nixpkgs (https://github.com/NixOS/nixpkgs/pull/456541).
