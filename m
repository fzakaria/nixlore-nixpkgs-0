From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goaway: 0.63.15 -> 0.63.17
Date: Thu, 18 Jun 2026 17:01:17 +0000
Message-ID: <533032.patch.42180b0ff33c@nixpkgs.nixlore.dev>
In-Reply-To: <533032@nixpkgs.nixlore.dev>
References: <533032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533032/commits/42180b0ff33c219cf7ebf61cfc84f06ab2076658
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goaway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goaway/package.nix b/pkgs/by-name/go/goaway/package.nix
index a0e9cb7965eb..6cb1b3f215fd 100644
--- a/pkgs/by-name/go/goaway/package.nix
+++ b/pkgs/by-name/go/goaway/package.nix
@@ -14,13 +14,13 @@
 let
   pnpm = pnpm_10;
 
-  version = "0.63.15";
+  version = "0.63.17";
 
   src = fetchFromGitHub {
     owner = "pommee";
     repo = "goaway";
     tag = "v${version}";
-    hash = "sha256-jtUAMCGdFmt89kchHdy9AnSMKu1rZeTLPcFIzqipOyw=";
+    hash = "sha256-cRx7XN8eaxqqI5+CWF93U4rgP8sH3HY4MPOA6VtqXK8=";
   };
 
   goaway-web = stdenvNoCC.mkDerivation (finalAttrs: {
