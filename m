From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_14/14]_hareThirdParty.hare-png:_0-unstable-2023-09-09_?= =?utf-8?q?=E2=86=92_0-unstable-2024-03-13,_mark_as_broken?=
Date: Sun, 01 Mar 2026 10:08:37 +0000
Message-ID: <495479.patch.e5aa9219b2cd@nixpkgs.nixlore.dev>
In-Reply-To: <495479@nixpkgs.nixlore.dev>
References: <495479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495479/commits/e5aa9219b2cd871f05613d95ec4ffda879078377
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-png/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-png/default.nix b/pkgs/development/hare-third-party/hare-png/default.nix
index f7349600e773..08029b59c70d 100644
--- a/pkgs/development/hare-third-party/hare-png/default.nix
+++ b/pkgs/development/hare-third-party/hare-png/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare-png";
-  version = "0-unstable-2023-09-09";
+  version = "0-unstable-2024-03-13";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare-png";
-    rev = "9deb848ae691d784c5cc7949153cfa04c67f90b6";
-    hash = "sha256-Q7xylsLVd/sp57kv6WzC7QHGN1xOsm7YEsYCbY/zi1Q=";
+    rev = "5ae7bc7f6caa6f89dcfd8e3ebed717b50c35e085";
+    hash = "sha256-DVXTlM3f5G5Zsra7KJn8++mmrEhAOr7q0kA4Ep66VKw=";
   };
 
   nativeBuildInputs = [ hareHook ];
@@ -30,5 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ mpl20 ];
     maintainers = with lib.maintainers; [ starzation ];
     inherit (hareHook.meta) platforms badPlatforms;
+    broken = true; # hare 0.26.0
   };
 })
