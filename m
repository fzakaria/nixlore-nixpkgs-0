From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satellite: 0.9.1 -> 0.9.2
Date: Fri, 27 Mar 2026 10:22:15 +0000
Message-ID: <504010.patch.09f27cf346df@nixpkgs.nixlore.dev>
In-Reply-To: <504010@nixpkgs.nixlore.dev>
References: <504010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504010/commits/09f27cf346dfd5fd29cc2e08f889fe10ffd3b821
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satellite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/satellite/package.nix b/pkgs/by-name/sa/satellite/package.nix
index 0fce6b646fd2..8b5689061046 100644
--- a/pkgs/by-name/sa/satellite/package.nix
+++ b/pkgs/by-name/sa/satellite/package.nix
@@ -11,7 +11,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "satellite";
-  version = "0.9.1";
+  version = "0.9.2";
 
   pyproject = true;
 
@@ -19,7 +19,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "tpikonen";
     repo = "satellite";
     tag = finalAttrs.version;
-    hash = "sha256-E/OKdVB+JDP/01ydEgA/B6+GMiVYB4jlPI70TW8HBDU=";
+    hash = "sha256-DubLxsqJsvCbfFD9jNkKHGd2Ur/bT7Ea5bHLijciwtI=";
   };
 
   nativeBuildInputs = [
