From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crackle: fix version
Date: Mon, 27 Jul 2026 23:10:21 +0000
Message-ID: <546473.patch.756d0afcf342@nixpkgs.nixlore.dev>
In-Reply-To: <546473@nixpkgs.nixlore.dev>
References: <546473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546473/commits/756d0afcf342085cfb456a8869488fd181366e87
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crackle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crackle/package.nix b/pkgs/by-name/cr/crackle/package.nix
index f70edfb8996f..af1241464c69 100644
--- a/pkgs/by-name/cr/crackle/package.nix
+++ b/pkgs/by-name/cr/crackle/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "crackle";
-  version = "unstable-2020-12-13";
+  version = "0.1-unstable-2020-12-12";
 
   src = fetchFromGitHub {
     owner = "mikeryan";
