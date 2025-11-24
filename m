From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asserts: 0.13.1 -> 0.14.0
Date: Mon, 24 Nov 2025 09:49:59 +0000
Message-ID: <464517.patch.ff9a38f9c5bd@nixpkgs.nixlore.dev>
In-Reply-To: <464517@nixpkgs.nixlore.dev>
References: <464517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464517/commits/ff9a38f9c5bd5529db93d191d7e66f627ee70eb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asserts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asserts/default.nix b/pkgs/development/python-modules/asserts/default.nix
index 76be0c518057..730cfe728791 100644
--- a/pkgs/development/python-modules/asserts/default.nix
+++ b/pkgs/development/python-modules/asserts/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "asserts";
-  version = "0.13.1";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "srittau";
     repo = "python-asserts";
     tag = "v${version}";
-    hash = "sha256-hjTzGCcURI0NH9pgZ6KB0J3tSbgIaneDnWr8zrLVG6M=";
+    hash = "sha256-nSL28LaKWVkzOmyI1TpCXJxyKdqpvK/YHRLUJ77sRA8=";
   };
 
   build-system = [
