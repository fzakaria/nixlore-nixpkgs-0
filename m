From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] kdePackages.spectacle: add `doc` & `man` outputs
Date: Fri, 05 Jun 2026 03:11:10 +0000
Message-ID: <528199.patch.7f348135ce97@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/7f348135ce97103afeaf33e00c112fc8c3cbbcd3
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/spectacle/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/plasma/spectacle/default.nix b/pkgs/kde/plasma/spectacle/default.nix
index 098bc2394cca..58aa6c854a0c 100644
--- a/pkgs/kde/plasma/spectacle/default.nix
+++ b/pkgs/kde/plasma/spectacle/default.nix
@@ -20,6 +20,12 @@ mkKdeDerivation {
     })
   ];
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   extraNativeBuildInputs = [ pkg-config ];
 
   extraBuildInputs = [
