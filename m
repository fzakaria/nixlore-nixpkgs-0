From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.dash-table: unbreak meta.homepage
Date: Sun, 30 Aug 2026 12:26:58 +0000
Message-ID: <558000.patch.b95e44c3db3c@nixpkgs.nixlore.dev>
In-Reply-To: <558000@nixpkgs.nixlore.dev>
References: <558000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558000/commits/b95e44c3db3ce3e719da768bc521b88346c18bc2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dash-table/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dash-table/default.nix b/pkgs/development/python-modules/dash-table/default.nix
index fd2de08e25a1..9e33d7d94978 100644
--- a/pkgs/development/python-modules/dash-table/default.nix
+++ b/pkgs/development/python-modules/dash-table/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "First-Class Interactive DataTable for Dash";
-    homepage = "https://dash.plot.ly/datatable";
+    homepage = "https://dash.plotly.com/datatable";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
