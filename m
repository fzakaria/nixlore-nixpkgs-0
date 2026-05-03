From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] python3Packages.authheaders: fix missing slash in changelog
Date: Sun, 03 May 2026 09:51:09 +0000
Message-ID: <516067.patch.5545e16de720@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/5545e16de72047b8fd5e52df3bc753b9cfe39ce5
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/authheaders/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/authheaders/default.nix b/pkgs/development/python-modules/authheaders/default.nix
index e3aad5cdd1f2..60ea50fba451 100644
--- a/pkgs/development/python-modules/authheaders/default.nix
+++ b/pkgs/development/python-modules/authheaders/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for the generation of email authentication headers";
     homepage = "https://github.com/ValiMail/authentication-headers";
-    changelog = "https://github.com/ValiMail/authentication-headers/blob${version}/CHANGES";
+    changelog = "https://github.com/ValiMail/authentication-headers/blob/${version}/CHANGES";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "dmarc-policy-find";
