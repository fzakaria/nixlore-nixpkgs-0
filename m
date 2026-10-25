From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mandown: relax python-slugify
Date: Sun, 25 Oct 2026 10:34:37 +0000
Message-ID: <578741.patch.70e38b350a49@nixpkgs.nixlore.dev>
In-Reply-To: <578741@nixpkgs.nixlore.dev>
References: <578741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578741/commits/70e38b350a49aedc1ba5033626a5f69413712af4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mandown/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mandown/default.nix b/pkgs/development/python-modules/mandown/default.nix
index 3f18f9a41923..b399e6292a18 100644
--- a/pkgs/development/python-modules/mandown/default.nix
+++ b/pkgs/development/python-modules/mandown/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage rec {
     "beautifulsoup4"
     "lxml"
     "pillow"
+    "python-slugify"
     "typer"
   ];
 
