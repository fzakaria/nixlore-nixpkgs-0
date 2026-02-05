From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] fastflix: 6.3.2 -> 6.3.3
Date: Thu, 05 Feb 2026 16:51:42 +0000
Message-ID: <487343.patch.00f6fe989670@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/00f6fe989670171a9a229fb95572784bea5b1980
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastflix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastflix/package.nix b/pkgs/by-name/fa/fastflix/package.nix
index 7508d46f5cb9..81ef8dc6a4b9 100644
--- a/pkgs/by-name/fa/fastflix/package.nix
+++ b/pkgs/by-name/fa/fastflix/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fastflix";
-  version = "6.3.2";
+  version = "6.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cdgriffith";
     repo = "FastFlix";
     tag = finalAttrs.version;
-    hash = "sha256-VzqkuTc2Q8WwpvkttDo2u8Q7kpCGbjz7pNzjrr6Bny4=";
+    hash = "sha256-IlU+CHJ0/oxeqNeFKO6j5MXn/Q+XKKFzo5U4MJ6o7OA=";
   };
 
   nativeBuildInputs = [
