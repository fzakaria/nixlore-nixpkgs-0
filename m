From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pihole-ftl: 6.7.1 -> 6.8
Date: Mon, 26 Oct 2026 07:07:08 +0000
Message-ID: <579106.patch.f2a6596c79cd@nixpkgs.nixlore.dev>
In-Reply-To: <579106@nixpkgs.nixlore.dev>
References: <579106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579106/commits/f2a6596c79cd3926d9cd1c7689c856c9b4b1552f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pihole-ftl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index 60b5f8972410..2db24cde5ef4 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pihole-ftl";
-  version = "6.7.1";
+  version = "6.8";
 
   src = fetchFromGitHub {
     owner = "pi-hole";
     repo = "FTL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TP4HFgZKAbrLaMeIkY4MKAAs86cAALXbgPwd8oc0BrA=";
+    hash = "sha256-KQiQ4qsUSvHGVEGAzNeCG4hcDVRDtJhW8+vNYN75LAY=";
   };
 
   nativeBuildInputs = [
