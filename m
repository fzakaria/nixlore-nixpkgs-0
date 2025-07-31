From: "Alexander Ben Nasrallah" <me@abn.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] lisp-modules: Fetch systems over HTTPS
Date: Thu, 31 Jul 2025 00:44:59 +0000
Message-ID: <429719.patch.ca7d34e71b41@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/ca7d34e71b412fe2e753f449b7d08ee1c7d2f6a4
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quicklisp does not support TLS (https://github.com/quicklisp/quicklisp-client/issues/167)
and therefore lists release with http in release.txt.

Since nixpkgs uses `fetchzip` we can change the source to be fetched
over HTTPS.
---
 .../import/repository/quicklisp.lisp          |   16 +-
 pkgs/development/lisp-modules/imported.nix    | 9408 ++++++++---------
 2 files changed, 4714 insertions(+), 4710 deletions(-)

[nixlore: this patch is 2319629 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/lisp-modules/import/repository/quicklisp.lisp b/pkgs/development/lisp-modules/import/repository/quicklisp.lisp
diff --git a/pkgs/development/lisp-modules/imported.nix b/pkgs/development/lisp-modules/imported.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ca7d34e71b412fe2e753f449b7d08ee1c7d2f6a4.patch
