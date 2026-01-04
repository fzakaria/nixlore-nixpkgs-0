From: =?utf-8?q?Isma=C3=AFl_Senhaji?= <134528+iSma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syspower: fix typo in URL
Date: Sun, 04 Jan 2026 21:04:53 +0000
Message-ID: <476956.patch.791ba15eeb4e@nixpkgs.nixlore.dev>
In-Reply-To: <476956@nixpkgs.nixlore.dev>
References: <476956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476956/commits/791ba15eeb4ecdeede817c4e9a3eb8d17072bb06
X-GitHub-Login: iSma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syspower/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/syspower/package.nix b/pkgs/by-name/sy/syspower/package.nix
index d7a01b8b387b..918cf4d9a830 100644
--- a/pkgs/by-name/sy/syspower/package.nix
+++ b/pkgs/by-name/sy/syspower/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Simple power menu/shutdown screen for Hyprland";
-    homepage = "https://gihub.com/System64fumo/syspower";
+    homepage = "https://github.com/System64fumo/syspower";
     license = lib.licenses.wtfpl;
     maintainers = with lib.maintainers; [ justdeeevin ];
     mainProgram = "syspower";
