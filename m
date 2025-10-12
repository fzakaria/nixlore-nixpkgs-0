From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2025.9.10 -> 2025.10.7
Date: Sun, 12 Oct 2025 18:58:56 +0000
Message-ID: <451434.patch.eaecc88f237e@nixpkgs.nixlore.dev>
In-Reply-To: <451434@nixpkgs.nixlore.dev>
References: <451434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451434/commits/eaecc88f237eb61bde55c058cbc3331bb1b54cda
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index c4277fb80ac9..abeb1a6e0677 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -21,16 +21,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mise";
-  version = "2025.9.10";
+  version = "2025.10.7";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     rev = "v${version}";
-    hash = "sha256-CPi0scFKv8+K/s7wh6cdURyzKA3frSPf59kq6Y2XDV0=";
+    hash = "sha256-Ccc2kYQa0LkLKuQEV4bOSbMU/IHkUVQdtSVmiCSWeyc=";
   };
 
-  cargoHash = "sha256-lbSGcnkiJYTI0VyUskxH+sxAUr+loI2mhyWaK/DgMN8=";
+  cargoHash = "sha256-/wv7moY3Ix0+Kxk8gI7fsaeX6O5oB1H/ugUBaBHyTSw=";
 
   nativeBuildInputs = [
     installShellFiles
