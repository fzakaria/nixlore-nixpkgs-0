From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sendme: 0.37.1 -> 0.37.2
Date: Thu, 03 Dec 2026 16:10:51 +0000
Message-ID: <597101.patch.0c7d4450a003@nixpkgs.nixlore.dev>
In-Reply-To: <597101@nixpkgs.nixlore.dev>
References: <597101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597101/commits/0c7d4450a00348ffb36d702a2af28376d5ccae87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sendme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sendme/package.nix b/pkgs/by-name/se/sendme/package.nix
index 30c736a24c5a..21d71864ef83 100644
--- a/pkgs/by-name/se/sendme/package.nix
+++ b/pkgs/by-name/se/sendme/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sendme";
-  version = "0.37.1";
+  version = "0.37.2";
 
   src = fetchFromGitHub {
     owner = "n0-computer";
     repo = "sendme";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ntlhrQ0TEUX9eMxi3u6hDTOsjMCxRdGPtSY7lKnd66k=";
+    hash = "sha256-SFZzEFBaVOpeS5s9Tx431zuUaXusTiYMsUWRjykaxzM=";
   };
 
-  cargoHash = "sha256-csabVe4KvIyI7fHYVN/IgfC4KFsMmGjDTJR0tCSuSoQ=";
+  cargoHash = "sha256-BLAZSDlhcANeadN3HakC7BhUSO8f4TLN8cnZJ5NPu3A=";
 
   # The tests require contacting external servers.
   doCheck = false;
