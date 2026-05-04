From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.avro3k: set license
Date: Mon, 04 May 2026 10:18:17 +0000
Message-ID: <516428.patch.512fff49428a@nixpkgs.nixlore.dev>
In-Reply-To: <516428@nixpkgs.nixlore.dev>
References: <516428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516428/commits/512fff49428a125c6f462bb09d2ef92d654e6103
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://pypi.org/project/avro3k/
---
 pkgs/development/python-modules/avro3k/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/avro3k/default.nix b/pkgs/development/python-modules/avro3k/default.nix
index 6f7474e6f40e..94c4d665a032 100644
--- a/pkgs/development/python-modules/avro3k/default.nix
+++ b/pkgs/development/python-modules/avro3k/default.nix
@@ -31,5 +31,6 @@ buildPythonPackage rec {
     description = "Serialization and RPC framework";
     mainProgram = "avro";
     homepage = "https://pypi.python.org/pypi/avro3k/";
+    license = lib.licenses.asl20;
   };
 }
