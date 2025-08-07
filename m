From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mantra: 2.0 -> 3.1
Date: Thu, 07 Aug 2025 01:44:16 +0000
Message-ID: <431643.patch.51682d518411@nixpkgs.nixlore.dev>
In-Reply-To: <431643@nixpkgs.nixlore.dev>
References: <431643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431643/commits/51682d51841149d5ef316cd84a95b40add1679ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mantra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mantra/package.nix b/pkgs/by-name/ma/mantra/package.nix
index fb4716103863..23ccad5f42c6 100644
--- a/pkgs/by-name/ma/mantra/package.nix
+++ b/pkgs/by-name/ma/mantra/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "mantra";
-  version = "2.0";
+  version = "3.1";
 
   src = fetchFromGitHub {
     owner = "MrEmpy";
     repo = "Mantra";
     tag = "v${version}";
-    hash = "sha256-fBcoKoTBGCyJS8+mzKXLGxcxmRsCcZFZEyMTnA5Rkbw=";
+    hash = "sha256-DnErXuMbCRK3WxhdyPj0dOUtGnCcmynPk/hYmOsOKVU=";
   };
 
   vendorHash = null;
