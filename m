From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] coqPackages.ConCert: modernize mkCoqDerivation release hash format
Date: Fri, 19 Sep 2025 09:02:08 +0000
Message-ID: <444273.patch.1e27971d4831@nixpkgs.nixlore.dev>
In-Reply-To: <444273@nixpkgs.nixlore.dev>
References: <444273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444273/commits/1e27971d483117c52f6b7a182c167c5bf14aef92
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ConCert/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/ConCert/default.nix b/pkgs/development/coq-modules/ConCert/default.nix
index da0ca0280fe7..917c45750891 100644
--- a/pkgs/development/coq-modules/ConCert/default.nix
+++ b/pkgs/development/coq-modules/ConCert/default.nix
@@ -27,8 +27,8 @@ mkCoqDerivation {
     lib.switch coq.coq-version [
       (case "9.1" "1.0.1")
     ] null;
-  release."1.0.1".sha256 = "sha256-HqbgUnGcZHkeG6qLf4qp/JT5oTPmdfOn1IJqnrloM2U=";
-  release."1.0.0".sha256 = "sha256-R+kWOZtR7T2LVQnHmLGDmGpLO0S76fPRWJpsO9nWqLE=";
+  release."1.0.1".hash = "sha256-HqbgUnGcZHkeG6qLf4qp/JT5oTPmdfOn1IJqnrloM2U=";
+  release."1.0.0".hash = "sha256-R+kWOZtR7T2LVQnHmLGDmGpLO0S76fPRWJpsO9nWqLE=";
   releaseRev = v: "v${v}";
 
   propagatedBuildInputs = [
