From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.comicon: relax python-slugify
Date: Sun, 25 Oct 2026 10:34:36 +0000
Message-ID: <578741.patch.8c5cb6dc8a4e@nixpkgs.nixlore.dev>
In-Reply-To: <578741@nixpkgs.nixlore.dev>
References: <578741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578741/commits/8c5cb6dc8a4e2c7e7a1bdd94d9dad55aeef44b2d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/comicon/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/comicon/default.nix b/pkgs/development/python-modules/comicon/default.nix
index c7669c180aea..a96261052d69 100644
--- a/pkgs/development/python-modules/comicon/default.nix
+++ b/pkgs/development/python-modules/comicon/default.nix
@@ -40,6 +40,7 @@ buildPythonPackage rec {
     "lxml"
     "pillow"
     "pypdf"
+    "python-slugify"
   ];
 
   doCheck = false; # test artifacts are not public
