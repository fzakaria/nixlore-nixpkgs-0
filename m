From: "CrystalSplitter" <crystal@crystalwobsite.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aseprite: Force Minimum CMake Policy Version to 3.5
Date: Fri, 10 Oct 2025 06:50:19 +0000
Message-ID: <450575.patch.e4bc3683423d@nixpkgs.nixlore.dev>
In-Reply-To: <450575@nixpkgs.nixlore.dev>
References: <450575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450575/commits/e4bc3683423d57d2a3823677f64e09aedba1a578
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit of a hack, but it builds fine, and
hopefully Aseprite will update it anyways itself before
this becomes an actual problem.

Fixes Issue #450572
---
 pkgs/by-name/as/aseprite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index 31350703b25e..ef4412988998 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -108,6 +108,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   '';
 
   cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
     "-DENABLE_DESKTOP_INTEGRATION=ON"
     "-DENABLE_UPDATER=OFF"
     "-DUSE_SHARED_CMARK=ON"
