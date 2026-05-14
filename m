From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hidapitester: 0.5 -> 0.6
Date: Thu, 14 May 2026 10:39:11 +0000
Message-ID: <520071.patch.01e03ca565b8@nixpkgs.nixlore.dev>
In-Reply-To: <520071@nixpkgs.nixlore.dev>
References: <520071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520071/commits/01e03ca565b82aefd7856d3d44a99c926c10ef06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hidapitester/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hidapitester/package.nix b/pkgs/by-name/hi/hidapitester/package.nix
index 50ad7fc0d24d..80f5dcc6452d 100644
--- a/pkgs/by-name/hi/hidapitester/package.nix
+++ b/pkgs/by-name/hi/hidapitester/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hidapitester";
-  version = "0.5";
+  version = "0.6";
 
   src = fetchFromGitHub {
     owner = "todbot";
     repo = "hidapitester";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OpLeKTouCB3efsXWJO0lZxUHxtDKeBY7OYk0HwC2NF4=";
+    hash = "sha256-WqyAaoiiuHbLAgfGpl4M3AHyWFl8KPGA/OaO2E/uix0=";
   };
 
   postUnpack = ''
