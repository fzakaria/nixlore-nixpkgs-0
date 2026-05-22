From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.tls:_2.0.2_=E2=86=92_2.1.0?=
Date: Fri, 22 May 2026 06:50:09 +0000
Message-ID: <522929.r4343177326@nixpkgs.nixlore.dev>
In-Reply-To: <522929@nixpkgs.nixlore.dev>
References: <522929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522929#pullrequestreview-4343177326
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The opam file declares a new dependency on `ptime` (which is currently probably propagated from somewhere), but probably sensible to add explictly. Other than that looks good.

(There is a new library tls_unix declared via dune, but seems like this is not a separate package on the opam level?!)
