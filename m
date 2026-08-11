From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages_5.chickenEggs: handle more unknown licenses
Date: Tue, 11 Aug 2026 07:00:50 +0000
Message-ID: <551370.patch.180add3ec3f8@nixpkgs.nixlore.dev>
In-Reply-To: <551370@nixpkgs.nixlore.dev>
References: <551370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551370/commits/180add3ec3f8bf6dee50c88196dbecdcdba960d8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/chicken/5/default.nix b/pkgs/development/compilers/chicken/5/default.nix
index 2cfcc1c3cf03..24af7d891055 100644
--- a/pkgs/development/compilers/chicken/5/default.nix
+++ b/pkgs/development/compilers/chicken/5/default.nix
@@ -76,6 +76,7 @@ lib.makeScope newScope (self: {
                 "lgpl-2.1-or-later" = lib.licenses.lgpl21Plus;
                 "lgpl-3" = lib.licenses.lgpl3Only;
                 "lgplv3" = lib.licenses.lgpl3Only;
+                "lgpl-3.0-or-later" = lib.licenses.lgpl3Plus;
                 "public-domain" = lib.licenses.publicDomain;
                 "srfi" = lib.licenses.bsd3;
                 "unicode" = lib.licenses.ucd;
