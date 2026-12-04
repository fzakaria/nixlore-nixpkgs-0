From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xreader: 4.6.11 -> 4.6.12
Date: Fri, 04 Dec 2026 09:01:07 +0000
Message-ID: <597424.patch.f57013e0d2b8@nixpkgs.nixlore.dev>
In-Reply-To: <597424@nixpkgs.nixlore.dev>
References: <597424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597424/commits/f57013e0d2b82961f857624a2ea6193f0b8d28b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xreader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xreader/package.nix b/pkgs/by-name/xr/xreader/package.nix
index 7fcbcd8a4a36..bea24ed93510 100644
--- a/pkgs/by-name/xr/xreader/package.nix
+++ b/pkgs/by-name/xr/xreader/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xreader";
-  version = "4.6.11";
+  version = "4.6.12";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xreader";
     rev = finalAttrs.version;
-    hash = "sha256-2MgSz8dS6TFyjf7eFJQyxz/+sxeZA3spKvaE6disFUo=";
+    hash = "sha256-V1WM6unTXwpDCkexKu4ihMpHnemW8cTfDKJCpxNgPx8=";
   };
 
   nativeBuildInputs = [
