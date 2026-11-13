From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: fix build by relaxing torch
Date: Fri, 13 Nov 2026 12:07:46 +0000
Message-ID: <587638.patch.bcc1381459b7@nixpkgs.nixlore.dev>
In-Reply-To: <587638@nixpkgs.nixlore.dev>
References: <587638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587638/commits/bcc1381459b785ad7cb5c9b339514a8c86e4bb94
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 4a679c039015..32a64513f941 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -87,6 +87,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "python-ipware"
     "redis"
     "regex"
+    "torch"
     "turbohtml"
     # requested by maintainer
     "imap-tools"
