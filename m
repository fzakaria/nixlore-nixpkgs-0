From: "Benjamin Lemouzy" <blemouzy.ml@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saleae-logic-2: 2.4.29 -> 2.4.36
Date: Thu, 30 Oct 2025 07:10:45 +0000
Message-ID: <456925.patch.190d3acdcdcc@nixpkgs.nixlore.dev>
In-Reply-To: <456925@nixpkgs.nixlore.dev>
References: <456925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456925/commits/190d3acdcdcc7235e4091b5666b3e47b69c426e9
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saleae-logic-2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index 3cea47a1a90a..1d37f2594d2b 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "saleae-logic-2";
-  version = "2.4.29";
+  version = "2.4.36";
   src = fetchurl {
     url = "https://downloads2.saleae.com/logic2/Logic-${version}-linux-x64.AppImage";
-    hash = "sha256-eCG2Al6MmWTCiYtaO6qIoNji4QreMryoZRcfKjk5d1c=";
+    hash = "sha256-M6sjmFHonByjh3rHnAMuSpFKkvOsXqd4XevFDxuEOp4=";
   };
   desktopItem = makeDesktopItem {
     name = "saleae-logic-2";
