From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rutorrent: 5.3.1 -> 5.3.4
Date: Thu, 02 Jul 2026 19:02:47 +0000
Message-ID: <537911.patch.cf20a1b47ad3@nixpkgs.nixlore.dev>
In-Reply-To: <537911@nixpkgs.nixlore.dev>
References: <537911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537911/commits/cf20a1b47ad33ec7ef5f7ba5d54c1a69d4d40a52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rutorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rutorrent/package.nix b/pkgs/by-name/ru/rutorrent/package.nix
index 11ae8465b548..d21c6ce59f5e 100644
--- a/pkgs/by-name/ru/rutorrent/package.nix
+++ b/pkgs/by-name/ru/rutorrent/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rutorrent";
-  version = "5.3.1";
+  version = "5.3.4";
 
   src = fetchFromGitHub {
     owner = "Novik";
     repo = "ruTorrent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UWXykIrpmnbjJZih+SAxmqjdu1+F/5ohBXxWLr5fa1c=";
+    hash = "sha256-o7qjai7Cj3SXYmuVFFd4z1QHoIEbnHRUomcjl6asFLQ=";
   };
 
   installPhase = ''
