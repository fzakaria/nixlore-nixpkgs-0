From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-devices-udev-rules: 1.0.0.61-unstable-2025-12-16 -> 1.0.0.61-unstable-2026-01-23
Date: Mon, 26 Jan 2026 14:03:40 +0000
Message-ID: <484028.patch.d52bb8f57dc3@nixpkgs.nixlore.dev>
In-Reply-To: <484028@nixpkgs.nixlore.dev>
References: <484028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484028/commits/d52bb8f57dc3f0d267149a10559d593ab36ea679
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-devices-udev-rules/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steam-devices-udev-rules/package.nix b/pkgs/by-name/st/steam-devices-udev-rules/package.nix
index 7a6d61fb6892..a6158a389a42 100644
--- a/pkgs/by-name/st/steam-devices-udev-rules/package.nix
+++ b/pkgs/by-name/st/steam-devices-udev-rules/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "steam-devices-udev-rules";
-  version = "1.0.0.61-unstable-2025-12-16";
+  version = "1.0.0.61-unstable-2026-01-23";
 
   src = fetchFromGitHub {
     owner = "ValveSoftware";
     repo = "steam-devices";
-    rev = "daf01bc7e1e3d65987ab0f6e2c93707170a686b3";
-    hash = "sha256-3eYZzn4b4RMCa6r1a1fFQohNNb4+5HfRtz8AaLDcoHs=";
+    rev = "e0ab31454b1c55468af14d08740b51f11581a324";
+    hash = "sha256-tuQu6s16bupaHw/u64VJxLC4qMdMBvgx7Df8LaPa0Sg=";
   };
 
   nativeBuildInputs = [
