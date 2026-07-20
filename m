From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiortc: 1.14.0 -> 1.15.0
Date: Mon, 20 Jul 2026 10:44:44 +0000
Message-ID: <543804.patch.c58e76962f76@nixpkgs.nixlore.dev>
In-Reply-To: <543804@nixpkgs.nixlore.dev>
References: <543804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543804/commits/c58e76962f768b2d4cbbd845781674e5eb8b649d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiortc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiortc/default.nix b/pkgs/development/python-modules/aiortc/default.nix
index 12710d9f4eaf..7f044c702c2d 100644
--- a/pkgs/development/python-modules/aiortc/default.nix
+++ b/pkgs/development/python-modules/aiortc/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "aiortc";
-  version = "1.14.0";
+  version = "1.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aiortc";
     repo = "aiortc";
     tag = version;
-    hash = "sha256-ZgxSaiKkJrA5XvUT1zq8kwqB8mOvn46vLWXHyJSsHbM=";
+    hash = "sha256-XuqitZv0VJmbcvLZK3tLsN0TLfjujL35mbcyBche5SQ=";
   };
 
   build-system = [
