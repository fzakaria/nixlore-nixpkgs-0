From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyxdia: remove Feyorsh from maintainers
Date: Thu, 29 Oct 2026 17:59:05 +0000
Message-ID: <580613.patch.ef26e500f080@nixpkgs.nixlore.dev>
In-Reply-To: <580613@nixpkgs.nixlore.dev>
References: <580613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580613/commits/ef26e500f080fcea681d077b7270edd3f2e9ac5e
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyxdia/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyxdia/default.nix b/pkgs/development/python-modules/pyxdia/default.nix
index 90f7a4ff81c3..01f2385ea487 100644
--- a/pkgs/development/python-modules/pyxdia/default.nix
+++ b/pkgs/development/python-modules/pyxdia/default.nix
@@ -100,7 +100,6 @@ buildPythonPackage {
     ];
     maintainers = with lib.maintainers; [
       connornelson
-      feyorsh
     ];
     broken = stdenv.hostPlatform.isDarwin;
   };
