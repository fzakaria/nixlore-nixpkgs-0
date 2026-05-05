From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/93] cbftp: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:40 +0000
Message-ID: <516961.patch.a57aaf77bec0@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/a57aaf77bec086efbd0cd8cf5cc705ffaff476ca
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbftp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cb/cbftp/package.nix b/pkgs/by-name/cb/cbftp/package.nix
index d358273c3837..183831c562aa 100644
--- a/pkgs/by-name/cb/cbftp/package.nix
+++ b/pkgs/by-name/cb/cbftp/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     install -D bin/* -t $out/bin/
-    install -D API README -t $out/share/doc/${pname}/
+    install -D API README -t $out/share/doc/cbftp/
 
     runHook postInstall
   '';
