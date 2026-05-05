From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/93] bftpd: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:18 +0000
Message-ID: <516961.patch.ab18ba2dc987@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/ab18ba2dc987ff1d7730be0de0396ff92041c203
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bf/bftpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bf/bftpd/package.nix b/pkgs/by-name/bf/bftpd/package.nix
index 01578c892844..b554c3193d81 100644
--- a/pkgs/by-name/bf/bftpd/package.nix
+++ b/pkgs/by-name/bf/bftpd/package.nix
@@ -35,8 +35,8 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    mkdir -p $out/share/doc/${pname}
-    mv $out/etc/*.conf $out/share/doc/${pname}
+    mkdir -p $out/share/doc/bftpd
+    mv $out/etc/*.conf $out/share/doc/bftpd
     rm -rf $out/{etc,var}
   '';
 
