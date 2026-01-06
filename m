From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-wifi-hotspot: fix patch hash
Date: Tue, 06 Jan 2026 13:55:25 +0000
Message-ID: <477441.patch.b88da0c7a7af@nixpkgs.nixlore.dev>
In-Reply-To: <477441@nixpkgs.nixlore.dev>
References: <477441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477441/commits/b88da0c7a7afbfce96defa13d07a636551ecc910
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-wifi-hotspot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linux-wifi-hotspot/package.nix b/pkgs/by-name/li/linux-wifi-hotspot/package.nix
index 2eda4a32df4d..4ef68e4f99e6 100644
--- a/pkgs/by-name/li/linux-wifi-hotspot/package.nix
+++ b/pkgs/by-name/li/linux-wifi-hotspot/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (fetchpatch {
       url = "https://github.com/lakinduakash/linux-wifi-hotspot/commit/a3fce4b3ee9371eeb7b300fa7e9f291d93986db3.patch";
-      hash = "sha256-tvWoYvQELYVq1Cr6NG+9kafYFHZloNMuOvaPeIbYlSI=";
+      hash = "sha256-4xQ3iRUlkNpoxHXABhMIgsoDY9nENN/9FtHD3UMyAhc=";
     })
   ];
 
