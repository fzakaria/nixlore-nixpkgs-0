From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amdsmi: 7.2.3 -> 7.2.4
Date: Sat, 06 Jun 2026 09:01:37 +0000
Message-ID: <528724.patch.d36a4c481ed2@nixpkgs.nixlore.dev>
In-Reply-To: <528724@nixpkgs.nixlore.dev>
References: <528724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528724/commits/d36a4c481ed23a312911203cf95ae6a0b95d2302
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/amdsmi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/amdsmi/default.nix b/pkgs/development/rocm-modules/amdsmi/default.nix
index 760b01e1c851..b4b1a221fb7b 100644
--- a/pkgs/development/rocm-modules/amdsmi/default.nix
+++ b/pkgs/development/rocm-modules/amdsmi/default.nix
@@ -21,7 +21,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amdsmi";
-  version = "7.2.3";
+  version = "7.2.4";
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
