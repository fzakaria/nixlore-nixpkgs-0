From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ranger: remove LC_ALL setting
Date: Sat, 29 Nov 2025 11:31:00 +0000
Message-ID: <466236.patch.b402b8183c3d@nixpkgs.nixlore.dev>
In-Reply-To: <466236@nixpkgs.nixlore.dev>
References: <466236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466236/commits/b402b8183c3dd78057a628b9bef788b708448053
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer necessary on Darwin
---
 pkgs/by-name/ra/ranger/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index e25575151d41..5ea3652ecda8 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -27,8 +27,6 @@ python3Packages.buildPythonApplication {
     hash = "sha256-vn1rAOFB2vq04Y/WAE44iH/b/zamAmvq8putUKwNqR8=";
   };
 
-  LC_ALL = "en_US.UTF-8";
-
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     astroid
