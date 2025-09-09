From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] last-resort: 16.000 -> 17.000
Date: Tue, 09 Sep 2025 17:01:39 +0000
Message-ID: <441514.patch.54c30e1f7bbb@nixpkgs.nixlore.dev>
In-Reply-To: <441514@nixpkgs.nixlore.dev>
References: <441514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441514/commits/54c30e1f7bbb2465dc2947395a28880fe6c06c6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/last-resort/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/last-resort/package.nix b/pkgs/by-name/la/last-resort/package.nix
index fb1a4e5411c5..5c7821f1066f 100644
--- a/pkgs/by-name/la/last-resort/package.nix
+++ b/pkgs/by-name/la/last-resort/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "last-resort";
-  version = "16.000";
+  version = "17.000";
 
   src = fetchurl {
     url = "https://github.com/unicode-org/last-resort-font/releases/download/${version}/LastResortHE-Regular.ttf";
-    hash = "sha256-YMSKv8BenyujNZnE3LpAEF0eznHTdh8LJvdaOLWxeJU=";
+    hash = "sha256-OpNv4jeenhZKj5gZCVy/U9kwWi0IUy2b5bSW9L5FvN4=";
   };
 
   dontUnpack = true;
