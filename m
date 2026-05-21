From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn: 2026.2 -> 2025.10
Date: Thu, 21 May 2026 04:08:09 +0000
Message-ID: <522471.patch.8c428d9be5a0@nixpkgs.nixlore.dev>
In-Reply-To: <522471@nixpkgs.nixlore.dev>
References: <522471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522471/commits/8c428d9be5a013497e5c7aaf16e420b3ae671825
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad-vpn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 58dd314a2d96..963909cd662d 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -89,14 +89,14 @@ let
   };
 
   hash = selectSystem {
-    x86_64-linux = "sha256-ewJ/XxqwVLF3/MsiN+AZ+jQodMr+JmPtpbcdXe6HNPo=";
-    aarch64-linux = "sha256-hpuLpDA3PMrlOkF172f0PZY+cGe2gBkRTWCwwwYJwQo=";
+    x86_64-linux = "sha256-Ov2TW45MN/t+dGuH+ITbym7hnv26Uk2uvw0lI44XvxE=";
+    aarch64-linux = "sha256-7Tq7AuV1WQ+eyg1Xctt0mV66aea9shS2Pvjzir5lTlY=";
   };
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mullvad-vpn";
-  version = "2026.2";
+  version = "2025.10";
 
   __structuredAttrs = true;
   strictDeps = true;
