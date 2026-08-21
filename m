From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urlscan: 1.0.9 -> 1.2.0
Date: Fri, 21 Aug 2026 08:18:48 +0000
Message-ID: <554977.patch.6390a3d2fac5@nixpkgs.nixlore.dev>
In-Reply-To: <554977@nixpkgs.nixlore.dev>
References: <554977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554977/commits/6390a3d2fac5380a5f393fbded1f1b18a1e81db1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urlscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ur/urlscan/package.nix b/pkgs/by-name/ur/urlscan/package.nix
index 11a098dc5081..412f5e86ac32 100644
--- a/pkgs/by-name/ur/urlscan/package.nix
+++ b/pkgs/by-name/ur/urlscan/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "urlscan";
-  version = "1.0.9";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firecat53";
     repo = "urlscan";
     tag = finalAttrs.version;
-    hash = "sha256-WWnWQRDo2Q023qLvR5gExE0uptYRGErnFmd7dZNJQ+k=";
+    hash = "sha256-ToZ4rom/FZ5n8qWRpuFO78V8AB50n80BBPsqEg8d0c4=";
   };
 
   build-system = with python3.pkgs; [
