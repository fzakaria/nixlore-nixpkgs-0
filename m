From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptcpdump: 0.37.0 -> 0.37.1
Date: Sun, 08 Nov 2026 19:18:35 +0000
Message-ID: <585061.patch.997f505b065f@nixpkgs.nixlore.dev>
In-Reply-To: <585061@nixpkgs.nixlore.dev>
References: <585061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585061/commits/997f505b065f085f03491c0557db0b5e2787bda8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/ptcpdump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pt/ptcpdump/package.nix b/pkgs/by-name/pt/ptcpdump/package.nix
index 3e2d5d21b2dc..42c2b95fedfb 100644
--- a/pkgs/by-name/pt/ptcpdump/package.nix
+++ b/pkgs/by-name/pt/ptcpdump/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ptcpdump";
-  version = "0.37.0";
+  version = "0.37.1";
 
   src = fetchFromGitHub {
     owner = "mozillazg";
     repo = "ptcpdump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ouH7VFWSCOElbmbSWAkmM4dtNVp545mC/FnoNAFtaEw=";
+    hash = "sha256-oLO7dYMWKv7uDt4UbtQtdsK1fny0O7Zfnb5QsmTMAA4=";
   };
 
   vendorHash = null;
