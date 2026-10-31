From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 26.10.18.03 -> 26.10.30.01
Date: Sat, 31 Oct 2026 16:27:25 +0000
Message-ID: <581466.patch.88ad991ac800@nixpkgs.nixlore.dev>
In-Reply-To: <581466@nixpkgs.nixlore.dev>
References: <581466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581466/commits/88ad991ac800801e056b2b29f4327f1b574119cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 4127be2ebe93..12e955baaae9 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -22,9 +22,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "26.10.18.03";
-  buildId = "5949"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "7d5b84c35b7ab4bce5d09daa1c043cc9767598ee";
+  version = "26.10.30.01";
+  buildId = "5959"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "60494698e7d0955b3bf747f91e4cd07a09135de3";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -37,7 +37,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-SmF/Q6xJFS52hdi4sqNyrT7KFDWsAakrMeijfF102kk=";
+    hash = "sha256-JU5d5x/Hp2zLh0rzRdeEx1MP5X+aXFnpGKf54NLCE58=";
   };
 
   nativeBuildInputs = [
