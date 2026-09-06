From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpcap: 1.10.6 -> 1.11.0
Date: Sun, 06 Sep 2026 12:59:45 +0000
Message-ID: <560539.patch.80670ae067e1@nixpkgs.nixlore.dev>
In-Reply-To: <560539@nixpkgs.nixlore.dev>
References: <560539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560539/commits/80670ae067e13bbbda636bb26964a384d645fd62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpcap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpcap/package.nix b/pkgs/by-name/li/libpcap/package.nix
index 5abab91f1a89..dd4fd15636cc 100644
--- a/pkgs/by-name/li/libpcap/package.nix
+++ b/pkgs/by-name/li/libpcap/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpcap";
-  version = "1.10.6";
+  version = "1.11.0";
 
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://www.tcpdump.org/release/libpcap-${finalAttrs.version}.tar.gz";
-    hash = "sha256-hy3REzf+GrAq2dT+4EfJ2iRNaVxt3zTi67cz79Ttiqk=";
+    hash = "sha256-WWOJvIVg6gJ9/524qvbBc9mSNm2a70uvXXxtGAtNSa0=";
   };
 
   outputs = [
