From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add nivalux
Date: Thu, 25 Dec 2025 10:48:22 +0000
Message-ID: <474063.patch.6247861f1245@nixpkgs.nixlore.dev>
In-Reply-To: <474063@nixpkgs.nixlore.dev>
References: <474063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474063/commits/6247861f1245261e463c28a39b7c13e27eecf515
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 5 +++++
 pkgs/by-name/sy/synology-drive-client/package.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d3ca955a9840..bb95907ed524 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18908,6 +18908,11 @@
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
