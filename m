From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.salib: 1.5.1 -> 1.5.2
Date: Fri, 17 Oct 2025 10:16:34 +0000
Message-ID: <452885.patch.2e5c41c767fc@nixpkgs.nixlore.dev>
In-Reply-To: <452885@nixpkgs.nixlore.dev>
References: <452885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452885/commits/2e5c41c767fc3973508024034650c0b4c4eca9ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/salib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/salib/default.nix b/pkgs/development/python-modules/salib/default.nix
index 9b1f1ccd799b..6f5c1052725f 100644
--- a/pkgs/development/python-modules/salib/default.nix
+++ b/pkgs/development/python-modules/salib/default.nix
@@ -14,12 +14,12 @@
 let
   finalAttrs = {
     pname = "salib";
-    version = "1.5.1";
+    version = "1.5.2";
     pyproject = true;
 
     src = fetchPypi {
       inherit (finalAttrs) pname version;
-      hash = "sha256-5KnDGbjdAplajcmD9XxFLLflttvUPnt4VskMtqMyu18=";
+      hash = "sha256-qO7txOh88HD370ULds3s0SDR5cYCqcNYVex3d1kflJ8=";
     };
 
     build-system = [
