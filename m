From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add nivalux
Date: Wed, 14 Jan 2026 13:50:32 +0000
Message-ID: <480042.patch.cba49de7165f@nixpkgs.nixlore.dev>
In-Reply-To: <480042@nixpkgs.nixlore.dev>
References: <480042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480042/commits/cba49de7165f3a1346a151a2ca2c36fdcd6276c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6247861f1245261e463c28a39b7c13e27eecf515)
---
 maintainers/maintainer-list.nix                   | 5 +++++
 pkgs/by-name/sy/synology-drive-client/package.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 43eaa108f3c0..2438f2cafe61 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18872,6 +18872,11 @@
     github = "nitsky";
     githubId = 492793;
   };
+  nivalux = {
+    name = "Nivalux";
+    github = "Nivalux";
+    githubId = 88719017;
+  };
   nix-julia = {
     name = "nix-julia";
     github = "nix-julia";
diff --git a/pkgs/by-name/sy/synology-drive-client/package.nix b/pkgs/by-name/sy/synology-drive-client/package.nix
index b9e39a4c2e40..9991da0558a5 100644
--- a/pkgs/by-name/sy/synology-drive-client/package.nix
+++ b/pkgs/by-name/sy/synology-drive-client/package.nix
@@ -27,6 +27,7 @@ let
     maintainers = with lib.maintainers; [
       jcouyang
       MoritzBoehme
+      nivalux
     ];
     platforms = [
       "x86_64-linux"
