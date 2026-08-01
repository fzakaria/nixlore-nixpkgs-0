From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.23.900 -> 2.24.900
Date: Sat, 01 Aug 2026 06:59:11 +0000
Message-ID: <547985.patch.8eb1d5efec68@nixpkgs.nixlore.dev>
In-Reply-To: <547985@nixpkgs.nixlore.dev>
References: <547985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547985/commits/8eb1d5efec68ae36cab0b6ce658933482ab7c825
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urllib3-future/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 287eb7e8da5e..f177bcc2fc19 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "urllib3-future";
-  version = "2.23.900";
+  version = "2.24.900";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = version;
-    hash = "sha256-niT+olKVEOohM7WDS1nSC3ssg5uK7BmqOTi9YxVXPg0=";
+    hash = "sha256-1ZBuXNZqIjJfhE+x1qNPXyhZ9eU7jlBI0DKUHlrKYpQ=";
   };
 
   postPatch = ''
