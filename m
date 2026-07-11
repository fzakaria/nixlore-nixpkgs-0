From: "fernvenue" <git@fernvenue.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wg-ddns: 1.3 -> 1.4
Date: Sat, 11 Jul 2026 08:01:15 +0000
Message-ID: <540662.patch.70c02714a576@nixpkgs.nixlore.dev>
In-Reply-To: <540662@nixpkgs.nixlore.dev>
References: <540662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540662/commits/70c02714a576de21c0d53223ecec7bc740dac765
X-GitHub-Login: fernvenue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wg-ddns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wg/wg-ddns/package.nix b/pkgs/by-name/wg/wg-ddns/package.nix
index 16cef33ce71a..5c34fdf41eae 100644
--- a/pkgs/by-name/wg/wg-ddns/package.nix
+++ b/pkgs/by-name/wg/wg-ddns/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "wg-ddns";
-  version = "1.3";
+  version = "1.4";
 
   src = fetchFromGitHub {
     owner = "fernvenue";
     repo = "wg-ddns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BV57jidn6bPWU/IhhQvIeMF4xHtTm2WZKm4MQRSMM5Y=";
+    hash = "sha256-Djh/H/PlpwVeJ3T2V/xG8AAJNznYmStCQEMd5uh38us=";
   };
 
-  vendorHash = "sha256-VfSLrWuvJF4XwAW2BQGxh+3v9RiWmPdysw/nIdt2A9M=";
+  vendorHash = "sha256-oJOpf7PPQvb5z7nqpW0YjOhsF0UiWt/nlwBvF2SdzsY=";
 
   meta = {
     description = "Lightweight tool that provides DDNS dynamic DNS support for WireGuard";
