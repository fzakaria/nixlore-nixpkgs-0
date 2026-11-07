From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zvm: 0.9.4 -> 0.9.5
Date: Sat, 07 Nov 2026 02:35:44 +0000
Message-ID: <584248.patch.08f0ad0419fc@nixpkgs.nixlore.dev>
In-Reply-To: <584248@nixpkgs.nixlore.dev>
References: <584248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584248/commits/08f0ad0419fc1134d3fa6eae9311f9ff4db27d06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zv/zvm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zv/zvm/package.nix b/pkgs/by-name/zv/zvm/package.nix
index d3ac8a5db6df..941deba1c0d9 100644
--- a/pkgs/by-name/zv/zvm/package.nix
+++ b/pkgs/by-name/zv/zvm/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "zvm";
-  version = "0.9.4";
+  version = "0.9.5";
 
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ buildGo127Module (finalAttrs: {
     owner = "tristanisham";
     repo = "zvm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cv9O9fUiYNYvSqH8RXcBXEhErK9lObqzHK9QBERJV7Y=";
+    hash = "sha256-slvzX4w1ZWB2j4EHaNT/saAaeuuCNkicPut2/YNURuM=";
   };
 
   vendorHash = "sha256-YIhYRq55WWcXz50DDRgMzzXNKbA16vlfKqlrgziD1qA=";
