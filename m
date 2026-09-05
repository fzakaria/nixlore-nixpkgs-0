From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pop-icon-theme: 3.5.0 -> 3.5.1
Date: Sat, 05 Sep 2026 04:46:51 +0000
Message-ID: <560106.patch.6fee384e6c0f@nixpkgs.nixlore.dev>
In-Reply-To: <560106@nixpkgs.nixlore.dev>
References: <560106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560106/commits/6fee384e6c0fc400d63dd999a82da84594e8a753
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pop-icon-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pop-icon-theme/package.nix b/pkgs/by-name/po/pop-icon-theme/package.nix
index 5c63faa3c794..bd50d6db2b42 100644
--- a/pkgs/by-name/po/pop-icon-theme/package.nix
+++ b/pkgs/by-name/po/pop-icon-theme/package.nix
@@ -11,13 +11,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "pop-icon-theme";
-  version = "3.5.0";
+  version = "3.5.1";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "icon-theme";
     rev = "v${version}";
-    sha256 = "sha256-V8xBZj6T4Ly/GHV0CVLZ1a4UZbmCkhYRe05qUfJk7Wg=";
+    sha256 = "sha256-4Ae06/ywjZUk6zHAk7CpYcK3Y2xSX+Rae/QZOE1ZT3I=";
   };
 
   nativeBuildInputs = [
