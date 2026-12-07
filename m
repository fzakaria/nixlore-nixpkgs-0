From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libewf: 20231119 -> 20260924
Date: Mon, 07 Dec 2026 06:54:33 +0000
Message-ID: <598635.patch.9b6d147b1dc4@nixpkgs.nixlore.dev>
In-Reply-To: <598635@nixpkgs.nixlore.dev>
References: <598635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598635/commits/9b6d147b1dc46dfe056f389f46ec9fd5d1e39f43
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libewf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libewf/package.nix b/pkgs/by-name/li/libewf/package.nix
index eccdff0594fe..35a95d531462 100644
--- a/pkgs/by-name/li/libewf/package.nix
+++ b/pkgs/by-name/li/libewf/package.nix
@@ -10,12 +10,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "20231119";
+  version = "20260924";
   pname = "libewf";
 
   src = fetchurl {
     url = "https://github.com/libyal/libewf/releases/download/${finalAttrs.version}/libewf-experimental-${finalAttrs.version}.tar.gz";
-    hash = "sha256-7AjUEaXasOzJV9ErZK2a4HMTaqhcBbLKd8M+A5SbKrc=";
+    hash = "sha256-4tpP24mZuFWUiGPRvLEelCevlZ54kJNJHtlNyjl5BbU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
