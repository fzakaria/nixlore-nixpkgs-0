From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] diffoscope: 300 -> 301
Date: Wed, 01 Oct 2025 20:57:53 +0000
Message-ID: <447829.patch.92c1dd40e079@nixpkgs.nixlore.dev>
In-Reply-To: <447829@nixpkgs.nixlore.dev>
References: <447829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447829/commits/92c1dd40e079cfebda08d8e3fff2fa9293c6aad4
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://diffoscope.org/news/diffoscope-301-released/
(cherry picked from commit f3ffa332d6dea9c05547a5aed97e35a176ccca1a)

Fix conflict in pkgs/by-name/di/diffoscope/package.nix by adding
`format = "setuptools";` from the cherry-picked commit.
---
 pkgs/by-name/di/diffoscope/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index ac2be924ea30..e41dbb45452c 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -106,11 +106,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "300";
+  version = "301";
+  format = "setuptools";
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-ByfAS1ygWex8FLGeaV1HouSb6ElDZjAhXV5xjpsltFE=";
+    hash = "sha256-piTdP812LgcxvvgvUOKUrkxVXCbclyQW8dp84beT7H4=";
   };
 
   outputs = [
