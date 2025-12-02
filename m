From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscalesd: 0.3.0 -> 0.4.0
Date: Tue, 02 Dec 2025 02:38:00 +0000
Message-ID: <467010.patch.4aa6a8db660d@nixpkgs.nixlore.dev>
In-Reply-To: <467010@nixpkgs.nixlore.dev>
References: <467010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467010/commits/4aa6a8db660d7589e558e852c32965c51e3e81ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscalesd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailscalesd/package.nix b/pkgs/by-name/ta/tailscalesd/package.nix
index 718b05df48d9..07efa2db98d2 100644
--- a/pkgs/by-name/ta/tailscalesd/package.nix
+++ b/pkgs/by-name/ta/tailscalesd/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "tailscalesd";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "cfunkhouser";
     repo = "tailscalesd";
     rev = "v${version}";
-    hash = "sha256-OcvLVsPtAIaGTxk5SKNme0+i0PsDc8uY/sDcM/L5yqU=";
+    hash = "sha256-avGgkGgzeupZwqRPT1juRyTs6udpefTI0W0rqmvhwk0=";
   };
 
-  vendorHash = "sha256-cBHAo2RL7Q6TJbv1QYrescMFwbSUnGlOmTqqt8CZ/qc=";
+  vendorHash = "sha256-DowF+3eTe+bC3wqfIznCaLwcl42vRyEzFCbMRZffZS8=";
 
   meta = {
     description = "Prometheus Service Discovery for Tailscale";
