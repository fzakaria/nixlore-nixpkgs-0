From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unicodecsv: set license
Date: Mon, 04 May 2026 13:06:33 +0000
Message-ID: <516504.patch.816dadc58cd2@nixpkgs.nixlore.dev>
In-Reply-To: <516504@nixpkgs.nixlore.dev>
References: <516504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516504/commits/816dadc58cd2ffedd868cc84f5a6a6ad613cf255
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/jdunck/python-unicodecsv/blob/master/LICENSE
---
 pkgs/development/python-modules/unicodecsv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/unicodecsv/default.nix b/pkgs/development/python-modules/unicodecsv/default.nix
index e5e6578e607a..d17af2994b96 100644
--- a/pkgs/development/python-modules/unicodecsv/default.nix
+++ b/pkgs/development/python-modules/unicodecsv/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Drop-in replacement for Python2's stdlib csv module, with unicode support";
     homepage = "https://github.com/jdunck/python-unicodecsv";
     maintainers = with lib.maintainers; [ koral ];
+    license = lib.licenses.bsd2WithViews;
   };
 }
