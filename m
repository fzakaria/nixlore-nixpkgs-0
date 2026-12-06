From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.valkey: fix build
Date: Sun, 06 Dec 2026 19:23:32 +0000
Message-ID: <598421.patch.540b67a589ff@nixpkgs.nixlore.dev>
In-Reply-To: <598421@nixpkgs.nixlore.dev>
References: <598421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598421/commits/540b67a589ff4244454b45ac5d8e8c015d5db50b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/valkey/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/valkey/default.nix b/pkgs/development/python-modules/valkey/default.nix
index 0bc2db84bdd1..139e60930259 100644
--- a/pkgs/development/python-modules/valkey/default.nix
+++ b/pkgs/development/python-modules/valkey/default.nix
@@ -42,9 +42,6 @@ buildPythonPackage (finalAttrs: {
     # valkey 9.2 compat, backport of
     # https://github.com/valkey-io/valkey-py/commit/e87c922292a3d199ef6a2a1502a0607e14fe8b39
     ./valkey-9.2-module-load-error.patch
-    # valkey 9.2 compat, backport of
-    # https://github.com/valkey-io/valkey-py/commit/e87c922292a3d199ef6a2a1502a0607e14fe8b39
-    ./valkey-9.2-module-load-error.patch
   ];
 
   build-system = [ hatchling ];
