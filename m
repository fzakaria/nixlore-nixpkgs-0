From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/32] kdePackages.kio: add `doc` output
Date: Fri, 05 Jun 2026 03:10:54 +0000
Message-ID: <528199.patch.83f536c0e764@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/83f536c0e7648f2e5748526ee881381793449c8d
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/frameworks/kio/default.nix b/pkgs/kde/frameworks/kio/default.nix
index f2ee6fb684e3..655f8ce7b2b2 100644
--- a/pkgs/kde/frameworks/kio/default.nix
+++ b/pkgs/kde/frameworks/kio/default.nix
@@ -14,6 +14,11 @@ mkKdeDerivation {
     ./allow-admin-from-store.patch
   ];
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   extraBuildInputs = [
     qt5compat
     qttools
