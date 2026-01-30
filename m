From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] coqPackages_9_0.paramcoq: init at 1.1.3+coq9.0
Date: Fri, 30 Jan 2026 14:56:12 +0000
Message-ID: <485359.patch.a2f9413ef925@nixpkgs.nixlore.dev>
In-Reply-To: <485359@nixpkgs.nixlore.dev>
References: <485359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485359/commits/a2f9413ef9252b2999c6d8006187e7aae5a810e6
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/paramcoq/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/paramcoq/default.nix b/pkgs/development/coq-modules/paramcoq/default.nix
index 3039d7092640..2687c890b740 100644
--- a/pkgs/development/coq-modules/paramcoq/default.nix
+++ b/pkgs/development/coq-modules/paramcoq/default.nix
@@ -12,7 +12,7 @@ mkCoqDerivation {
     with lib.versions;
     lib.switch coq.version [
       {
-        case = range "8.10" "8.20";
+        case = range "8.10" "9.0";
         out = "1.1.3+coq${coq.coq-version}";
       }
       {
@@ -23,6 +23,7 @@ mkCoqDerivation {
   displayVersion = {
     paramcoq = "...";
   };
+  release."1.1.3+coq9.0".sha256 = "sha256-zibQ9nBadSElpyI8iMTDRW/mqtxmxClaVb24o5W6ajE=";
   release."1.1.3+coq8.20".sha256 = "sha256-34xDOz/2xO39fnQW6Zb9CI2EKFuJZjrAdOpMEmwuzY0=";
   release."1.1.3+coq8.19".sha256 = "sha256-5NVsdLXaoz6qrr5ra5YfoHeuK4pEf8JX/X9+SZA0U+U=";
   release."1.1.3+coq8.18".sha256 = "sha256-hNBaj9hB+OzwXsOX+TOXtDLjA5oP4EmEgseLwxFxW+I=";
