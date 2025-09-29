From: "betalars" <contact@betalars.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added advaita to the second spot where its needed
Date: Mon, 29 Sep 2025 17:56:25 +0000
Message-ID: <447250.patch.65d83d949de1@nixpkgs.nixlore.dev>
In-Reply-To: <447250@nixpkgs.nixlore.dev>
References: <447250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447250/commits/65d83d949de1ceee12b7723912ec4bfe4a1ba6a2
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 026e34ad7004..da417a35b307 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  adwaita-icon-theme,
   boehmgc,
   boost,
   cairo,
