From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vja: 6.0.3 -> 6.1.1
Date: Thu, 08 Oct 2026 21:05:26 +0000
Message-ID: <571873.patch.78c6bfb0b4e2@nixpkgs.nixlore.dev>
In-Reply-To: <571873@nixpkgs.nixlore.dev>
References: <571873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571873/commits/78c6bfb0b4e27f9a1b04fbc30a13932efe6dc607
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vj/vja/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vj/vja/package.nix b/pkgs/by-name/vj/vja/package.nix
index b2908f090e98..b419b31c4be1 100644
--- a/pkgs/by-name/vj/vja/package.nix
+++ b/pkgs/by-name/vj/vja/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "vja";
-  version = "6.0.3";
+  version = "6.1.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "ce72";
     repo = "vja";
     tag = finalAttrs.version;
-    hash = "sha256-wyKhDwqQXDU+DaVJo0LCyK1KV1vkRPbrUDs46x7hBEI=";
+    hash = "sha256-/HmhZBp67V271r+aREvcZC8aNrJDW+YnD14rCvBf0u0=";
   };
 
   build-system = [
