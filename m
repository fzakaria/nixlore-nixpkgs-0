From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jump: 0.67.0 -> 0.69.0
Date: Mon, 21 Sep 2026 14:29:20 +0000
Message-ID: <565563.patch.7f8f344b3939@nixpkgs.nixlore.dev>
In-Reply-To: <565563@nixpkgs.nixlore.dev>
References: <565563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565563/commits/7f8f344b3939b0b869e9f124764bec8346bf5a01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/jump/package.nix b/pkgs/by-name/ju/jump/package.nix
index eb080e8c11a5..dbb8f9db44c5 100644
--- a/pkgs/by-name/ju/jump/package.nix
+++ b/pkgs/by-name/ju/jump/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "jump";
-  version = "0.67.0";
+  version = "0.69.0";
 
   src = fetchFromGitHub {
     owner = "gsamokovarov";
     repo = "jump";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/vMQIbpfnEzBhyCUgSd4XpeC9cEX/+AYIRDTOqgmCec=";
+    hash = "sha256-IXLL7HoPZ3zZ6RvgjxbkUgqPbvzeD8ZWkouSsxxG4t4=";
   };
 
   vendorHash = "sha256-nMUqZWdq//q/DNthvpKiYLq8f95O0QoItyX5w4vHzSA=";
