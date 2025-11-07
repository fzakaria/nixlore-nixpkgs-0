From: "Piper McCorkle" <piper@cloudflare.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cloudflared: 2025.10.1 -> 2025.11.1
Date: Fri, 07 Nov 2025 17:43:04 +0000
Message-ID: <459523.patch.bfc6a10efb60@nixpkgs.nixlore.dev>
In-Reply-To: <459523@nixpkgs.nixlore.dev>
References: <459523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459523/commits/bfc6a10efb6021a510d8ea12810369b2869fef34
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflared/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflared/package.nix b/pkgs/by-name/cl/cloudflared/package.nix
index f666fc411b1d..551c6487b263 100644
--- a/pkgs/by-name/cl/cloudflared/package.nix
+++ b/pkgs/by-name/cl/cloudflared/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "cloudflared";
-  version = "2025.10.1";
+  version = "2025.11.1";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "cloudflared";
     tag = version;
-    hash = "sha256-5GEvmal1ZaUp1wOEsjngDSXj9AuAm1PyUw92xq/YT58=";
+    hash = "sha256-OspDwmh8rzGaHlLfQiUxQzDNxBdzkBJbPrmL1YN7BtM=";
   };
 
   vendorHash = null;
