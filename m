From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: 4.24.1 -> 4.28.0
Date: Sat, 14 Nov 2026 08:28:26 +0000
Message-ID: <588016.patch.6784813d5424@nixpkgs.nixlore.dev>
In-Reply-To: <588016@nixpkgs.nixlore.dev>
References: <588016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588016/commits/6784813d5424a6db508a638c9b0f6e71aa48df34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/ledger-live-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/ledger-live-desktop/package.nix b/pkgs/by-name/le/ledger-live-desktop/package.nix
index 703a299412a8..a2e048363603 100644
--- a/pkgs/by-name/le/ledger-live-desktop/package.nix
+++ b/pkgs/by-name/le/ledger-live-desktop/package.nix
@@ -8,11 +8,11 @@
 
 let
   pname = "ledger-live-desktop";
-  version = "4.24.1";
+  version = "4.28.0";
 
   src = fetchurl {
     url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
-    hash = "sha256-c+KvJuRKiZH/+9fiPvFhtXamtCF8A8eBsmn20/GC7YA=";
+    hash = "sha256-kaRhYhfcI5aOXaAPt3QtFm4X+a2DTHRANbn+lmY4jZo=";
   };
 
   appimageContents = appimageTools.extract {
