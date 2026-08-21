From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryzen-smu: 0.1.7-unstable-2026-04-25 -> 0.1.7-unstable-2026-08-15
Date: Fri, 21 Aug 2026 16:51:07 +0000
Message-ID: <555135.patch.31f06c60c3aa@nixpkgs.nixlore.dev>
In-Reply-To: <555135@nixpkgs.nixlore.dev>
References: <555135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555135/commits/31f06c60c3aacaf248e265a6e89d661f34054159
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ryzen-smu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
index cdabc99cfbd5..3e7e25bc3f34 100644
--- a/pkgs/os-specific/linux/ryzen-smu/default.nix
+++ b/pkgs/os-specific/linux/ryzen-smu/default.nix
@@ -5,7 +5,7 @@
   kernel,
 }:
 let
-  version = "0.1.7-unstable-2026-04-25";
+  version = "0.1.7-unstable-2026-08-15";
 
   ## Upstream has not been merging PRs.
   ## Nixpkgs maintainers are providing a
@@ -14,8 +14,8 @@ let
   src = fetchFromGitHub {
     owner = "amkillam";
     repo = "ryzen_smu";
-    rev = "0bb95d961664c7a0ac180f849fa16fe7da71922d";
-    hash = "sha256-cv0WMvUqrl5C7b5cdQJ4JXDGEzMhwUuNLsYEYobElu4=";
+    rev = "d2983668300dd2a598e5a7dc40e71ce0678cc270";
+    hash = "sha256-OmEoycRO3hGkqueLa0i6AzmwMEbdkkPrwJkMyYxOTek=";
   };
 
   monitor-cpu = stdenv.mkDerivation {
