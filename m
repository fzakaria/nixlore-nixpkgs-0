From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: unpin tika-client
Date: Tue, 17 Mar 2026 20:28:13 +0000
Message-ID: <500820.patch.44e10fe3a671@nixpkgs.nixlore.dev>
In-Reply-To: <500820@nixpkgs.nixlore.dev>
References: <500820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500820/commits/44e10fe3a67128f1468f23aa7a430bf34b7e7724
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index b1d984507375..8e4f10a458ac 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -179,6 +179,7 @@ python.pkgs.buildPythonApplication rec {
     "gotenberg-client"
     "redis"
     "scikit-learn"
+    "tika-client"
     # requested by maintainer
     "ocrmypdf"
   ];
