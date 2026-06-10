From: "DmitriySafiullin" <dmisaf@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintaners: add DimseBoms
Date: Wed, 10 Jun 2026 13:17:30 +0000
Message-ID: <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
In-Reply-To: <530353@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353/commits/2f34fbb6ae2c5d909741e7137eb06ce9532be76a
X-GitHub-Login: DimseBoms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                         | 6 ++++++
 pkgs/by-name/ca/cable/package.nix                       | 2 +-
 pkgs/development/python-modules/jack-client/default.nix | 2 +-
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8e6e1d2b93ac..970e8634e392 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6957,6 +6957,12 @@
     github = "DimitarNestorov";
     githubId = 8790386;
   };
+  DimseBoms = {
+     name = "Dmitriy Safiullin";
+     github = "DimseBoms";
+     githubId = 72513291;
+     email = "dmisaf@posteo.net";
+   };
   diniamo = {
     name = "diniamo";
     email = "diniamo53@gmail.com";
diff --git a/pkgs/by-name/ca/cable/package.nix b/pkgs/by-name/ca/cable/package.nix
index 532a303845ed..3b4ec9883835 100644
--- a/pkgs/by-name/ca/cable/package.nix
+++ b/pkgs/by-name/ca/cable/package.nix
@@ -89,7 +89,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "GUI to dynamically modify PipeWire and WirePlumber settings at runtime";
     homepage = "https://github.com/magillos/Cable";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ DimseBoms ];
     mainProgram = "cable";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
index f66027860dc0..afe42e1c9999 100644
--- a/pkgs/development/python-modules/jack-client/default.nix
+++ b/pkgs/development/python-modules/jack-client/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     description = "JACK Audio Connection Kit client for Python";
     homepage = "https://github.com/spatialaudio/jackclient-python";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ DimseBoms ];
     platforms = lib.platforms.linux;
   };
 }
