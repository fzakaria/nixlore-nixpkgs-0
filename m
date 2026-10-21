From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] deutex: add keenanweaver to maintainers
Date: Wed, 21 Oct 2026 22:11:51 +0000
Message-ID: <577059.patch.fdc0749fc304@nixpkgs.nixlore.dev>
In-Reply-To: <577059@nixpkgs.nixlore.dev>
References: <577059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577059/commits/fdc0749fc30408b23e17c77b7562eaa218001790
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deutex/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
index 71ef2e3633cd..5c18dace0b94 100644
--- a/pkgs/by-name/de/deutex/package.nix
+++ b/pkgs/by-name/de/deutex/package.nix
@@ -62,7 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
       hpnd
       lgpl21Plus
     ];
-    maintainers = with lib.maintainers; [ thetaoofsu ];
+    maintainers = with lib.maintainers; [
+      keenanweaver
+      thetaoofsu
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "deutex";
   };
