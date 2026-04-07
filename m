From: "algorithmiker" <104317939+algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tango-cpp: add meta.changelog
Date: Tue, 07 Apr 2026 14:57:29 +0000
Message-ID: <507632.patch.e3183e23e7f2@nixpkgs.nixlore.dev>
In-Reply-To: <507632@nixpkgs.nixlore.dev>
References: <507632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507632/commits/e3183e23e7f241686c0ce98740045216700c5868
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-cpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tango-cpp/package.nix b/pkgs/by-name/ta/tango-cpp/package.nix
index 3f172dfe7092..1a5ca1ce21d8 100644
--- a/pkgs/by-name/ta/tango-cpp/package.nix
+++ b/pkgs/by-name/ta/tango-cpp/package.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Tango Distributed Control System - C++ library";
     homepage = "https://gitlab.com/tango-controls/cppTango";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${finalAttrs.version}/RELEASE_NOTES.md";
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.gilice ];
