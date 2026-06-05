From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/32] kdePackages.kservice: add `man` output
Date: Fri, 05 Jun 2026 03:11:01 +0000
Message-ID: <528199.patch.a68cf0aadc28@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/a68cf0aadc28fc58ace1202328654075e83cffe6
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kservice/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/frameworks/kservice/default.nix b/pkgs/kde/frameworks/kservice/default.nix
index ed773cee5147..94eb3ba52983 100644
--- a/pkgs/kde/frameworks/kservice/default.nix
+++ b/pkgs/kde/frameworks/kservice/default.nix
@@ -7,5 +7,11 @@ mkKdeDerivation {
     # explode less when sycoca is deleted
     ./handle-sycoca-deletion.patch
   ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta.mainProgram = "kbuildsycoca6";
 }
