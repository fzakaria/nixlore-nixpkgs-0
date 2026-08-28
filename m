From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] xlink: remove superfluous definition of CMAKE_BUILD_TYPE
Date: Fri, 28 Aug 2026 02:32:42 +0000
Message-ID: <557230.patch.28b5d404f60c@nixpkgs.nixlore.dev>
In-Reply-To: <557230@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230/commits/28b5d404f60ca575f58e1a827ad31e53b1363e99
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlink/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xl/xlink/package.nix b/pkgs/by-name/xl/xlink/package.nix
index 4b0ba60a0fd8..e5cbfac8dd29 100644
--- a/pkgs/by-name/xl/xlink/package.nix
+++ b/pkgs/by-name/xl/xlink/package.nix
@@ -48,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "XLINK_BUILD_EXAMPLES" true)
     (lib.cmakeBool "XLINK_BUILD_TESTS" true)
     (lib.cmakeBool "XLINK_LIBUSB_SYSTEM" true)
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
   ];
 
   postInstall = ''
