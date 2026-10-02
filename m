From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] net-news-wire: 7.1.3 -> 7.1.5
Date: Fri, 02 Oct 2026 16:46:46 +0000
Message-ID: <569503.patch.f36560724bab@nixpkgs.nixlore.dev>
In-Reply-To: <569503@nixpkgs.nixlore.dev>
References: <569503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569503/commits/f36560724bab90d6957f912490fa19542c9ec762
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/net-news-wire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/net-news-wire/package.nix b/pkgs/by-name/ne/net-news-wire/package.nix
index 58dce6ef954b..54e1f0882cf4 100644
--- a/pkgs/by-name/ne/net-news-wire/package.nix
+++ b/pkgs/by-name/ne/net-news-wire/package.nix
@@ -9,11 +9,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "net-news-wire";
-  version = "7.1.3";
+  version = "7.1.5";
 
   src = fetchurl {
     url = "https://github.com/Ranchero-Software/NetNewsWire/releases/download/mac-${version}/NetNewsWire${version}.zip";
-    hash = "sha256-smbsPnbBGCefEKFyrnQN1v6uGmkUICXESmWTRMayc2c=";
+    hash = "sha256-9QW6/5iq3VNvaTqUkiXJoUxxVylaN+nUUjtz9Uwl0YM=";
   };
 
   sourceRoot = ".";
