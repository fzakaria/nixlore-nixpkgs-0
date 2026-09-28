From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltspice: 26.0.2 -> 26.1.1
Date: Mon, 28 Sep 2026 11:40:27 +0000
Message-ID: <567842.patch.51539257bde7@nixpkgs.nixlore.dev>
In-Reply-To: <567842@nixpkgs.nixlore.dev>
References: <567842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567842/commits/51539257bde755a8bd027b2cbbd7f3b3cec70032
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltspice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
index 9caa7212b3a4..f7d3efdf47bd 100644
--- a/pkgs/by-name/lt/ltspice/package.nix
+++ b/pkgs/by-name/lt/ltspice/package.nix
@@ -11,10 +11,10 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ltspice";
-  version = "26.0.2";
+  version = "26.1.1";
   src = fetchurl {
     url = "https://ltspice.analog.com/download/${finalAttrs.version}/LTspice64.msi";
-    hash = "sha256-SF2r0tfYKT3nM6OZcZ9lOO/aSlS0ixgaFOBycRhphNM=";
+    hash = "sha256-JJ6948hOAfTOW1/3jGx1iPBJusha4WNfloz9vk9OzQM=";
   };
   dontUnpack = true;
   dontConfigure = true;
