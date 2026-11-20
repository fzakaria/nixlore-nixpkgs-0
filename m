From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rocqPackages.ConCert: no longer compiles on Rocq 9.1
Date: Fri, 20 Nov 2026 10:31:33 +0000
Message-ID: <590801.patch.b0866aab52df@nixpkgs.nixlore.dev>
In-Reply-To: <590801@nixpkgs.nixlore.dev>
References: <590801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590801/commits/b0866aab52df9a0db5c592c6d416b43043effa5c
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/ConCert/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/ConCert/default.nix b/pkgs/development/rocq-modules/ConCert/default.nix
index 917c45750891..c3f463dddcf8 100644
--- a/pkgs/development/rocq-modules/ConCert/default.nix
+++ b/pkgs/development/rocq-modules/ConCert/default.nix
@@ -25,7 +25,8 @@ mkCoqDerivation {
     in
 
     lib.switch coq.coq-version [
-      (case "9.1" "1.0.1")
+      # No longer compiles on Rocq 9.1
+      # (case "9.1" "1.0.1")
     ] null;
   release."1.0.1".hash = "sha256-HqbgUnGcZHkeG6qLf4qp/JT5oTPmdfOn1IJqnrloM2U=";
   release."1.0.0".hash = "sha256-R+kWOZtR7T2LVQnHmLGDmGpLO0S76fPRWJpsO9nWqLE=";
