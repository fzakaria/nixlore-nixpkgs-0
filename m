From: "Nicole Venner" <nvenner@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] maintainers: add cappuccinocosmico
Date: Tue, 14 Apr 2026 17:18:56 +0000
Message-ID: <510027.patch.4aca675eb62f@nixpkgs.nixlore.dev>
In-Reply-To: <510027@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027/commits/4aca675eb62f23215aa4ec9b69a823c0002a5d22
X-GitHub-Login: cappuccinocosmico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 6 ++++++
 pkgs/by-name/em/emissary/package.nix | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 410e5fe28876..026624134c3d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4428,6 +4428,12 @@
     github = "caperren";
     githubId = 4566591;
   };
+  cappuccinocosmico = {
+    name = "Nicole Venner";
+    email = "nvenner@protonmail.ch";
+    github = "cappuccinocosmico";
+    githubId = 12666459;
+  };
   CaptainJawZ = {
     email = "CaptainJawZ@outlook.com";
     name = "Danilo Reyes";
diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
index 0b94d36bd8a7..73bb41271229 100644
--- a/pkgs/by-name/em/emissary/package.nix
+++ b/pkgs/by-name/em/emissary/package.nix
@@ -59,6 +59,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://eepnet.github.io/emissary/";
     license = lib.licenses.mit; # https://github.com/eepnet/emissary/blob/master/LICENSE (found an apache2 as well but thats for https://github.com/altonen/emissary/commit/c4a1c849ebfceba892adce53f512f1f099721de2)
     mainProgram = "emissary-cli";
-    maintainers = [ lib.maintainers.N4CH723HR3R ];
+    maintainers = [
+      lib.maintainers.N4CH723HR3R
+      lib.maintainers.cappuccinocosmico
+    ];
   };
 })
