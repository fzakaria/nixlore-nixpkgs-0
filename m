From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-navigator: 26.9.0 -> 26.10.0
Date: Thu, 22 Oct 2026 09:08:02 +0000
Message-ID: <577253.patch.37ef38e73985@nixpkgs.nixlore.dev>
In-Reply-To: <577253@nixpkgs.nixlore.dev>
References: <577253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577253/commits/37ef38e73985d8280f1b097d6509de01bca86267
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-navigator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansible-navigator/package.nix b/pkgs/by-name/an/ansible-navigator/package.nix
index f48a06f7344b..395f8aecc2fa 100644
--- a/pkgs/by-name/an/ansible-navigator/package.nix
+++ b/pkgs/by-name/an/ansible-navigator/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ansible-navigator";
-  version = "26.9.0";
+  version = "26.10.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "ansible_navigator";
-    hash = "sha256-MLzoipI+LPjNmFAC56ITwr1iUuxJYmDaYlMUaw2hi5Y=";
+    hash = "sha256-7ib6s5I6ViQcWlTCNQ+noPMjwEp0gNyiQMtPcF8Udc0=";
   };
 
   build-system = with python3Packages; [
