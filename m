From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.atlassian-python-api: 4.0.7 -> 5.0.5
Date: Sun, 16 Aug 2026 08:18:54 +0000
Message-ID: <553254.patch.5db463a8332b@nixpkgs.nixlore.dev>
In-Reply-To: <553254@nixpkgs.nixlore.dev>
References: <553254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553254/commits/5db463a8332b538685f7bf3cd886460849738e2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atlassian-python-api/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atlassian-python-api/default.nix b/pkgs/development/python-modules/atlassian-python-api/default.nix
index b45eae544e2a..d67239d490c1 100644
--- a/pkgs/development/python-modules/atlassian-python-api/default.nix
+++ b/pkgs/development/python-modules/atlassian-python-api/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "atlassian-python-api";
-  version = "4.0.7";
+  version = "5.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "atlassian-api";
     repo = "atlassian-python-api";
     tag = finalAttrs.version;
-    hash = "sha256-8zfM/3apGMo6sTPA5ESu2SkgVOJUA09Wz/pGR12fA7c=";
+    hash = "sha256-U3QsKYYkEBR5JAkeCns0me2EnHvzjkdUOtz1BTkk2NE=";
   };
 
   build-system = [ setuptools ];
