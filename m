From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chickenPackages_6: handle new license
Date: Tue, 06 Oct 2026 14:30:54 +0000
Message-ID: <570908.patch.011b38cb3994@nixpkgs.nixlore.dev>
In-Reply-To: <570908@nixpkgs.nixlore.dev>
References: <570908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570908/commits/011b38cb3994470da926d13f0b864434d9d79734
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/common/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/chicken/common/default.nix b/pkgs/development/compilers/chicken/common/default.nix
index f98d345e8fdb..ae4fd513d9db 100644
--- a/pkgs/development/compilers/chicken/common/default.nix
+++ b/pkgs/development/compilers/chicken/common/default.nix
@@ -92,6 +92,7 @@ lib.makeScope newScope (self: {
                 "lgpl-3" = lib.licenses.lgpl3Only;
                 "lgplv3" = lib.licenses.lgpl3Only;
                 "lgpl-3.0-or-later" = lib.licenses.lgpl3Plus;
+                "licenseref-owl-0.9.4" = lib.licenses.owl094;
                 "public-domain" = lib.licenses.publicDomain;
                 "srfi" = lib.licenses.bsd3;
                 "unicode" = lib.licenses.ucd;
