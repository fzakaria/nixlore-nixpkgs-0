From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gotosocial: 0.21.0 -> 0.21.1
Date: Thu, 05 Mar 2026 13:09:45 +0000
Message-ID: <496884.patch.af08d083e304@nixpkgs.nixlore.dev>
In-Reply-To: <496884@nixpkgs.nixlore.dev>
References: <496884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496884/commits/af08d083e304cce267407d207a1cb8ced3ed3798
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotosocial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index f9a9fb2f0b25..8821ec7d7528 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -10,13 +10,13 @@
 }:
 buildGo124Module (finalAttrs: {
   pname = "gotosocial";
-  version = "0.21.0";
+  version = "0.21.1";
 
   src = fetchFromCodeberg {
     owner = "superseriousbusiness";
     repo = "gotosocial";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ifSm3tV8P435v7WUS2BYXfVS3FHu9Axz3IQWGdTw3Bg=";
+    hash = "sha256-LnxEvOLv+NBjdAbxxtilegW/xqBvMzy3CGM75yJsW0s=";
   };
 
   vendorHash = null;
