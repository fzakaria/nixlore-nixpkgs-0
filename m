From: "Jaco Malan" <jacomalan.12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenwallet: change name to pname
Date: Thu, 27 Nov 2025 12:14:35 +0000
Message-ID: <465575.patch.ad50f9a5216b@nixpkgs.nixlore.dev>
In-Reply-To: <465575@nixpkgs.nixlore.dev>
References: <465575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465575/commits/ad50f9a5216b4e19d5c4d0e15e65341a93f6379d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit adee6199754d8625dc2898fa5c11ca6c92744f20)
---
 pkgs/by-name/ei/eigenwallet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
index a2574ae9617d..29f5571c974f 100644
--- a/pkgs/by-name/ei/eigenwallet/package.nix
+++ b/pkgs/by-name/ei/eigenwallet/package.nix
@@ -11,7 +11,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "eigenwallet";
+  pname = "eigenwallet";
   version = "3.3.7";
 
   src = fetchurl {
