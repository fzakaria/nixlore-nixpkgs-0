From: "SchweGELBin" <schwegelbin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mautrix-gmessages: enable checks
Date: Sat, 17 Jan 2026 13:59:38 +0000
Message-ID: <481037.patch.b1bf5f8ae621@nixpkgs.nixlore.dev>
In-Reply-To: <481037@nixpkgs.nixlore.dev>
References: <481037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481037/commits/b1bf5f8ae621d52c879579abeaf85adb2cf6566c
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-gmessages/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
index 26672876d8d3..c553613675c3 100644
--- a/pkgs/by-name/ma/mautrix-gmessages/package.nix
+++ b/pkgs/by-name/ma/mautrix-gmessages/package.nix
@@ -38,7 +38,7 @@ buildGoModule rec {
   buildInputs = lib.optional (!withGoolm) olm;
   tags = lib.optional withGoolm "goolm";
 
-  doCheck = false;
+  doCheck = true;
 
   passthru = {
     updateScript = nix-update-script { };
