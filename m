From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] z3: add xiaoxiangmoe to maintainers
Date: Tue, 08 Dec 2026 11:38:16 +0000
Message-ID: <599203.patch.04a092ab2fa4@nixpkgs.nixlore.dev>
In-Reply-To: <599203@nixpkgs.nixlore.dev>
References: <599203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599203/commits/04a092ab2fa4d1329113ea458335e3541b4534a7
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z3/z3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index d9a36b942c88..69023f42bf72 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -178,6 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       thoughtpolice
       numinit
+      xiaoxiangmoe
     ];
     pkgConfigModules = [ "z3" ];
   };
