From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] gnutar: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:20 +0000
Message-ID: <568700.patch.9b428983b08d@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/9b428983b08d8f38590a5983b31f5c712b0410b0
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnutar/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gn/gnutar/package.nix b/pkgs/by-name/gn/gnutar/package.nix
index c7b072b71d10..7bd3ccc41445 100644
--- a/pkgs/by-name/gn/gnutar/package.nix
+++ b/pkgs/by-name/gn/gnutar/package.nix
@@ -93,5 +93,11 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     platforms = lib.platforms.all;
     priority = 10;
+    identifiers.cpeParts = {
+      vendor = "gnu";
+      product = "tar";
+      inherit (finalAttrs) version;
+      update = "*";
+    };
   };
 })
