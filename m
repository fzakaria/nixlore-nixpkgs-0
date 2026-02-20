From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudgoat: 2.3.1 -> 2.4.0
Date: Fri, 20 Feb 2026 11:00:40 +0000
Message-ID: <492432.patch.bdd40a8237f9@nixpkgs.nixlore.dev>
In-Reply-To: <492432@nixpkgs.nixlore.dev>
References: <492432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492432/commits/bdd40a8237f9165d649d1dd11fcb99696a712158
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudgoat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudgoat/package.nix b/pkgs/by-name/cl/cloudgoat/package.nix
index 95c0b9f9caaa..00127c5d0b75 100644
--- a/pkgs/by-name/cl/cloudgoat/package.nix
+++ b/pkgs/by-name/cl/cloudgoat/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cloudgoat";
-  version = "2.3.1";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RhinoSecurityLabs";
     repo = "cloudgoat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GYhi4rh+JXyUQkRkE5XsbczWbGEt1zqsALBQcwRWJbI=";
+    hash = "sha256-Y41Q6mVt0XY8nZnRGTXdc0HaQapd55FUe8mhwU0NKrM=";
   };
 
   build-system = with python3.pkgs; [ poetry-core ];
