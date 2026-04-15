From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: unpin imap-tools
Date: Wed, 15 Apr 2026 05:15:17 +0000
Message-ID: <510171.patch.db0d0fd35e0a@nixpkgs.nixlore.dev>
In-Reply-To: <510171@nixpkgs.nixlore.dev>
References: <510171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510171/commits/db0d0fd35e0acc3fb52436b99ac790da8ab10b45
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index b10e93e142a9..28abf1746711 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -181,6 +181,7 @@ python.pkgs.buildPythonApplication rec {
     "scikit-learn"
     "tika-client"
     # requested by maintainer
+    "imap-tools"
     "ocrmypdf"
   ];
 
