From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/93] crudini: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:05 +0000
Message-ID: <516961.patch.74125884aed6@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/74125884aed6c9a561a97afd5405803ff9977d4a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crudini/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crudini/package.nix b/pkgs/by-name/cr/crudini/package.nix
index d1e3ac00d4fe..1bdab36503c6 100644
--- a/pkgs/by-name/cr/crudini/package.nix
+++ b/pkgs/by-name/cr/crudini/package.nix
@@ -36,7 +36,7 @@ python3Packages.buildPythonApplication rec {
     # this just creates the man page
     make all
 
-    install -Dm444 -t $out/share/doc/${pname} README.md EXAMPLES
+    install -Dm444 -t $out/share/doc/crudini README.md EXAMPLES
     installManPage *.1
   '';
 
