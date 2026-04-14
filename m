From: "Nikolaos Karaolidis" <nick@karaolidis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oracle-instantclient: install sqlldr and wrc
Date: Tue, 14 Apr 2026 09:22:20 +0000
Message-ID: <509869.patch.7f2df57b6e3f@nixpkgs.nixlore.dev>
In-Reply-To: <509869@nixpkgs.nixlore.dev>
References: <509869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509869/commits/7f2df57b6e3fd7d6ef8cb0594a2682f928f2be22
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nikolaos Karaolidis <nick@karaolidis.com>
---
 pkgs/by-name/or/oracle-instantclient/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/oracle-instantclient/package.nix b/pkgs/by-name/or/oracle-instantclient/package.nix
index 15500b514e62..aee5daa0bf79 100644
--- a/pkgs/by-name/or/oracle-instantclient/package.nix
+++ b/pkgs/by-name/or/oracle-instantclient/package.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     mkdir -p "$out/"{bin,include,lib,"share/java","share/${pname}-${version}/demo/"} $lib/lib
-    install -Dm755 {adrci,genezi,uidrvci,sqlplus,exp,expdp,imp,impdp} $out/bin
+    install -Dm755 {adrci,genezi,uidrvci,sqlplus,exp,expdp,imp,impdp,sqlldr,wrc} $out/bin
 
     # cp to preserve symlinks
     cp -P *${extLib}* $lib/lib
