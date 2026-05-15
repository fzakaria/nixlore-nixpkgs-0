From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu78: 78.2 -> 78.3
Date: Fri, 15 May 2026 16:49:12 +0000
Message-ID: <520556.patch.532f30ba92de@nixpkgs.nixlore.dev>
In-Reply-To: <520556@nixpkgs.nixlore.dev>
References: <520556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520556/commits/532f30ba92de71bb757232f098e36b926d333fd7
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/development/libraries/icu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/icu/default.nix b/pkgs/development/libraries/icu/default.nix
index e2cc58b95a9c..03194c9310fc 100644
--- a/pkgs/development/libraries/icu/default.nix
+++ b/pkgs/development/libraries/icu/default.nix
@@ -24,8 +24,8 @@ let
 in
 {
   icu78 = make-icu {
-    version = "78.2";
-    hash = "sha256-Pploe1xDXUsgljDi0uu3mQbJhGheeGNQeLZy4DyJ3zU=";
+    version = "78.3";
+    hash = "sha256-Oi56R2BLpwLzRYeDCOb+/sphLuiVz0pfIi55Vfq/4MA=";
   };
   icu77 = make-icu {
     version = "77.1";
