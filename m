From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cooper-hewitt: fix version
Date: Mon, 27 Jul 2026 23:35:01 +0000
Message-ID: <546485.patch.333a01f48ba0@nixpkgs.nixlore.dev>
In-Reply-To: <546485@nixpkgs.nixlore.dev>
References: <546485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546485/commits/333a01f48ba099b84bf9b86ad60ec6aed150887d
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cooper-hewitt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cooper-hewitt/package.nix b/pkgs/by-name/co/cooper-hewitt/package.nix
index 4fd140fa1621..380a1a477bff 100644
--- a/pkgs/by-name/co/cooper-hewitt/package.nix
+++ b/pkgs/by-name/co/cooper-hewitt/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "cooper-hewitt";
-  version = "unstable-2014-06-09";
+  version = "1.000-unstable-2014-06-09";
 
   src = fetchzip {
     url = "https://web.archive.org/web/20221004145117/https://www.cooperhewitt.org/wp-content/uploads/fonts/CooperHewitt-OTF-public.zip";
