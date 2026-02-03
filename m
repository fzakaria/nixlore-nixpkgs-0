From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] ngn-k: unstable-2025-01-04 -> unstable-2025-11-17
Date: Tue, 03 Feb 2026 01:32:09 +0000
Message-ID: <486455.patch.6168abdfe0f4@nixpkgs.nixlore.dev>
In-Reply-To: <486455@nixpkgs.nixlore.dev>
References: <486455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486455/commits/6168abdfe0f439b90870663d907156e5c7055720
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngn-k/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index 60292be97dd0..b6e52bcafff1 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "ngn-k";
-  version = "0-unstable-2025-01-04";
+  version = "0-unstable-2025-11-17";
 
   src = fetchFromCodeberg {
     owner = "ngn";
     repo = "k";
-    rev = "feb51a61443dac03213c4e97edd8df679a4a3aaa";
-    sha256 = "14v2bwbgaxi1rsq5xabp5dmv0bl0vga3lhzwdxyvsyl9q7qybf55";
+    rev = "717063f24921d5aff405a39cf7643efedb5bb365";
+    hash = "sha256-rUMi+VetQc139PjbFJXlSkmYEuK5wtM6LpQ/f1tcB1s=";
   };
 
   patches = [
