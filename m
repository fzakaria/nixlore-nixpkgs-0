From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecsk: 0.9.3 -> 0.9.5
Date: Thu, 04 Jun 2026 21:33:14 +0000
Message-ID: <528141.patch.6c3ee882f013@nixpkgs.nixlore.dev>
In-Reply-To: <528141@nixpkgs.nixlore.dev>
References: <528141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528141/commits/6c3ee882f0135686510b61e17bc70822f0dde566
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecsk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ec/ecsk/package.nix b/pkgs/by-name/ec/ecsk/package.nix
index 9f0ea9cc0588..bc3e2eba6411 100644
--- a/pkgs/by-name/ec/ecsk/package.nix
+++ b/pkgs/by-name/ec/ecsk/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ecsk";
-  version = "0.9.3";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "yukiarrr";
     repo = "ecsk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1nrV7NslOIXQDHsc7c5YfaWhoJ8kfkEQseoVVeENrHM=";
+    hash = "sha256-wCv3wyD2KM4Jzawd6Z4JFLCafsDp0W40ygbB05h7r0I=";
     fetchSubmodules = true;
   };
 
