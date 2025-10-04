From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] paratype-pt-mono: use custom license
Date: Sat, 04 Oct 2025 14:58:17 +0000
Message-ID: <448555.patch.6c20cbd90a82@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/6c20cbd90a82b3efb2fd17355b82fca8ff1d8991
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paratype-pt-mono/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paratype-pt-mono/package.nix b/pkgs/by-name/pa/paratype-pt-mono/package.nix
index 10c2c8ec3372..85df4d37804f 100644
--- a/pkgs/by-name/pa/paratype-pt-mono/package.nix
+++ b/pkgs/by-name/pa/paratype-pt-mono/package.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation {
     homepage = "http://www.paratype.ru/public/";
     description = "Open Paratype font";
 
-    license = "Open Paratype license";
+    license = lib.licenses.paratype;
     # no commercial distribution of the font on its own
     # must rename on modification
     # http://www.paratype.ru/public/pt_openlicense.asp
