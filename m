From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.htseq: set license
Date: Mon, 04 May 2026 10:19:45 +0000
Message-ID: <516433.patch.a8c40b15eab3@nixpkgs.nixlore.dev>
In-Reply-To: <516433@nixpkgs.nixlore.dev>
References: <516433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516433/commits/a8c40b15eab354298fb232ac99a1f49871e13bc6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://htseq.readthedocs.io/en/latest/
---
 pkgs/development/python-modules/htseq/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/htseq/default.nix b/pkgs/development/python-modules/htseq/default.nix
index da4fdbb92200..807755a4de81 100644
--- a/pkgs/development/python-modules/htseq/default.nix
+++ b/pkgs/development/python-modules/htseq/default.nix
@@ -66,5 +66,6 @@ buildPythonPackage rec {
     homepage = "https://htseq.readthedocs.io/";
     description = "Framework to work with high-throughput sequencing data";
     maintainers = with lib.maintainers; [ unode ];
+    license = lib.licenses.gpl3Plus;
   };
 }
