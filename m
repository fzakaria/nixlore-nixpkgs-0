From: "Raroh73" <96078496+Raroh73@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop raroh73
Date: Sun, 12 Oct 2025 14:00:00 +0000
Message-ID: <451353.patch.7117f2104431@nixpkgs.nixlore.dev>
In-Reply-To: <451353@nixpkgs.nixlore.dev>
References: <451353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451353/commits/7117f21044315adb43ba9502b72928ea1fa1f68a
X-GitHub-Login: Raroh73
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ------
 nixos/modules/services/web-apps/commafeed.nix               | 2 +-
 nixos/tests/commafeed.nix                                   | 2 +-
 .../editors/vscode/extensions/continue.continue/default.nix | 5 +----
 pkgs/applications/editors/vscode/extensions/default.nix     | 4 ++--
 .../vscode/extensions/timonwong.shellcheck/default.nix      | 2 +-
 pkgs/by-name/co/commafeed/package.nix                       | 2 +-
 7 files changed, 7 insertions(+), 16 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c585e3bebb09..82eaaf6c24e8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21482,12 +21482,6 @@
     githubId = 11351304;
     name = "Ricardo Ardissone";
   };
-  raroh73 = {
-    email = "me@raroh73.com";
-    github = "Raroh73";
-    githubId = 96078496;
-    name = "Raroh73";
-  };
   rasendubi = {
     email = "rasen.dubi@gmail.com";
     github = "rasendubi";
diff --git a/nixos/modules/services/web-apps/commafeed.nix b/nixos/modules/services/web-apps/commafeed.nix
index 15aad73a2585..4286591b8295 100644
--- a/nixos/modules/services/web-apps/commafeed.nix
+++ b/nixos/modules/services/web-apps/commafeed.nix
@@ -111,5 +111,5 @@ in
     };
   };
 
-  meta.maintainers = [ lib.maintainers.raroh73 ];
+  meta.maintainers = [ ];
 }
diff --git a/nixos/tests/commafeed.nix b/nixos/tests/commafeed.nix
index c93619e46635..18c5df00265f 100644
--- a/nixos/tests/commafeed.nix
+++ b/nixos/tests/commafeed.nix
@@ -15,5 +15,5 @@
     server.succeed("curl --fail --silent http://localhost:8082")
   '';
 
-  meta.maintainers = [ lib.maintainers.raroh73 ];
+  meta.maintainers = [ ];
 }
diff --git a/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix b/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix
index 9f79e54bdfcc..d3cffdbb3dcf 100644
--- a/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix
@@ -41,10 +41,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=Continue.continue";
     homepage = "https://github.com/continuedev/continue";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      raroh73
-      flacks
-    ];
+    maintainers = with lib.maintainers; [ flacks ];
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 1b613f2a491c..82fdab6cd0eb 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3871,7 +3871,7 @@ let
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=redhat.vscode-yaml";
           homepage = "https://github.com/redhat-developer/vscode-yaml";
           license = lib.licenses.mit;
-          maintainers = [ lib.maintainers.raroh73 ];
+          maintainers = [ ];
         };
       };
 
@@ -5386,7 +5386,7 @@ let
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=yzhang.markdown-all-in-one";
           homepage = "https://github.com/yzhang-gh/vscode-markdown";
           license = lib.licenses.mit;
-          maintainers = [ lib.maintainers.raroh73 ];
+          maintainers = [ ];
         };
       };
 
diff --git a/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix b/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix
index 564746c29f4a..863df7593ab3 100644
--- a/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix
@@ -26,6 +26,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=timonwong.shellcheck";
     homepage = "https://github.com/vscode-shellcheck/vscode-shellcheck";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.raroh73 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/co/commafeed/package.nix b/pkgs/by-name/co/commafeed/package.nix
index 105b8daa28ea..b9d086fa9983 100644
--- a/pkgs/by-name/co/commafeed/package.nix
+++ b/pkgs/by-name/co/commafeed/package.nix
@@ -101,6 +101,6 @@ maven.buildMavenPackage {
     homepage = "https://github.com/Athou/commafeed";
     license = lib.licenses.asl20;
     mainProgram = "commafeed";
-    maintainers = [ lib.maintainers.raroh73 ];
+    maintainers = [ ];
   };
 }
