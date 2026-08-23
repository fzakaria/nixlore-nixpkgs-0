From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdfsam-basic: rename rev -> tag in src
Date: Sun, 23 Aug 2026 16:28:13 +0000
Message-ID: <555790.patch.717d8ec73497@nixpkgs.nixlore.dev>
In-Reply-To: <555790@nixpkgs.nixlore.dev>
References: <555790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555790/commits/717d8ec734972568b34dd6680196212cf59c4bbf
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfsam-basic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdfsam-basic/package.nix b/pkgs/by-name/pd/pdfsam-basic/package.nix
index d6cfa7e3fabc..32a9571fdd71 100644
--- a/pkgs/by-name/pd/pdfsam-basic/package.nix
+++ b/pkgs/by-name/pd/pdfsam-basic/package.nix
@@ -117,7 +117,7 @@ maven.buildMavenPackage rec {
   src = fetchFromGitHub {
     owner = "torakiki";
     repo = "pdfsam";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-RbCZ7HQvb2FN5JxsdZvjFeMTt/N2qJE9iK7vGezSuD8=";
   };
 
