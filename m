From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lispPackages.frugal-uuid: drop frugal-uuid/benchmark system
Date: Sat, 14 Feb 2026 14:14:23 +0000
Message-ID: <490396.patch.1d30cdc312fb@nixpkgs.nixlore.dev>
In-Reply-To: <490396@nixpkgs.nixlore.dev>
References: <490396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490396/commits/1d30cdc312fbbd5d1398c5d04c62f4340d02b8f5
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses an old version of trivial-benchmark package name.
---
 pkgs/development/lisp-modules/packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 9de406ee736d..83399f8ec787 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -395,7 +395,6 @@ let
         systems = [
           "frugal-uuid"
           "frugal-uuid/non-frugal"
-          "frugal-uuid/benchmark"
           "frugal-uuid/test"
         ];
         lispLibs =
