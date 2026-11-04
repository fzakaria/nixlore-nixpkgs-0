From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eliza: 0-unstable-2026-09-19 -> 0-unstable-2026-10-25
Date: Wed, 04 Nov 2026 00:15:33 +0000
Message-ID: <582913.patch.dc607f61e768@nixpkgs.nixlore.dev>
In-Reply-To: <582913@nixpkgs.nixlore.dev>
References: <582913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582913/commits/dc607f61e7680820faa50d6f066d2eea59ad1753
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eliza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
index 61a44c45fa8e..bbd2df0f4655 100644
--- a/pkgs/by-name/el/eliza/package.nix
+++ b/pkgs/by-name/el/eliza/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eliza";
-  version = "0-unstable-2026-09-19";
+  version = "0-unstable-2026-10-25";
   src = fetchFromGitHub {
     owner = "anthay";
     repo = "ELIZA";
-    rev = "4ac38e6694526f2a5c849014d3312a20cdddf842";
-    hash = "sha256-uXCO6fpf8x94fLwydB7qXTAVum1Y/IvBsxPqIQe+ELw=";
+    rev = "30eb61bc1c36a439b344276110e4942a42b0e7a4";
+    hash = "sha256-qLnV6ABc0m/QcZxlNSHS94DbDaaZfpwmfbQznJikg8c=";
   };
 
   doCheck = true;
