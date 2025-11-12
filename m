From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: unpin ocrmypdf
Date: Wed, 12 Nov 2025 00:10:31 +0000
Message-ID: <460811.patch.1f36c3ea9543@nixpkgs.nixlore.dev>
In-Reply-To: <460811@nixpkgs.nixlore.dev>
References: <460811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460811/commits/1f36c3ea9543b0870042cc6261b220337ab36572
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 1c8ebd1e2174..729714f10ad2 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -171,6 +171,7 @@ python.pkgs.buildPythonApplication rec {
     "django-cors-headers"
     "drf-spectacular-sidecar"
     "filelock"
+    "ocrmypdf"
     "redis"
   ];
 
