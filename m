From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netmaker-full: 1.7.0 -> 1.8.0
Date: Tue, 17 Nov 2026 22:00:38 +0000
Message-ID: <589652.patch.c8791b9b2621@nixpkgs.nixlore.dev>
In-Reply-To: <589652@nixpkgs.nixlore.dev>
References: <589652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589652/commits/c8791b9b262177f61150835ab91be970c1f39079
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/netmaker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/netmaker/default.nix b/pkgs/applications/networking/netmaker/default.nix
index b8ca2cad758d..72665cbb3c26 100644
--- a/pkgs/applications/networking/netmaker/default.nix
+++ b/pkgs/applications/networking/netmaker/default.nix
@@ -17,16 +17,16 @@
 
 buildGoModule rec {
   pname = "netmaker";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "gravitl";
     repo = "netmaker";
     rev = "v${version}";
-    hash = "sha256-buPgYC9556KkdWC3pwyN5Mf9wJrYaJYwyuyeg9bvE94=";
+    hash = "sha256-V7FmflwUMSGS/QDkt68LopGzafFQlWwnvLyBj2qqDGM=";
   };
 
-  vendorHash = "sha256-9pWcY4PaLLwFD0dg5Rn8c20yc3EucRvjin6zVdELn8A=";
+  vendorHash = "sha256-Srgbr83/i/7YG6KOgTP0pBeS8J98AmzSCiqtVXHwHg0=";
 
   inherit subPackages;
 
