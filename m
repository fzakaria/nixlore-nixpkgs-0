From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nodejs_20: 20.20.1 -> 20.20.2
Date: Tue, 24 Mar 2026 21:48:03 +0000
Message-ID: <503168.patch.71903a8f2d52@nixpkgs.nixlore.dev>
In-Reply-To: <503168@nixpkgs.nixlore.dev>
References: <503168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503168/commits/71903a8f2d5205c3ca0b35a1030fd6b77c174f7f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v20.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
index 8d201e3dc593..c30df6a7f038 100644
--- a/pkgs/development/web/nodejs/v20.nix
+++ b/pkgs/development/web/nodejs/v20.nix
@@ -34,8 +34,8 @@ let
   ];
 in
 buildNodejs {
-  version = "20.20.1";
-  sha256 = "e540efdd6750f838e867daf9ab9d90ea195423f915613d05d87105f4d2ecd186";
+  version = "20.20.2";
+  sha256 = "7aeeacdb858299e09a3e0510d4bb8b266923894a9e3ac0058ba89d4ecf4a4cca";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
