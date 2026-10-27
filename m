From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qtile: fix tests with pytest 9
Date: Tue, 27 Oct 2026 12:22:21 +0000
Message-ID: <579639.patch.8f5e700a4f8d@nixpkgs.nixlore.dev>
In-Reply-To: <579639@nixpkgs.nixlore.dev>
References: <579639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579639/commits/8f5e700a4f8dc062e18d14c8987c80da330b0641
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index ce575f2151b9..153afe05f253 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -168,8 +168,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   pytestFlags = [
-    "--reruns 3"
-    "--reruns-delay 5"
+    "--reruns=3"
+    "--reruns-delay=5"
   ];
 
   preCheck = ''
