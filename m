From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amdsmi: 7.2.2 -> 7.2.3
Date: Mon, 11 May 2026 03:12:13 +0000
Message-ID: <518913.patch.ffd15c444630@nixpkgs.nixlore.dev>
In-Reply-To: <518913@nixpkgs.nixlore.dev>
References: <518913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518913/commits/ffd15c444630754bd45943538061ee990ea15bef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/amdsmi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/amdsmi/default.nix b/pkgs/development/rocm-modules/amdsmi/default.nix
index 584b862bf044..760b01e1c851 100644
--- a/pkgs/development/rocm-modules/amdsmi/default.nix
+++ b/pkgs/development/rocm-modules/amdsmi/default.nix
@@ -21,7 +21,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amdsmi";
-  version = "7.2.2";
+  version = "7.2.3";
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
