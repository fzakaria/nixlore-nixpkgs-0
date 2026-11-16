From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.clevercsv: mark broken with chardet 6
Date: Mon, 16 Nov 2026 22:18:05 +0000
Message-ID: <589206.patch.a5022071a6cc@nixpkgs.nixlore.dev>
In-Reply-To: <589206@nixpkgs.nixlore.dev>
References: <589206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589206/commits/a5022071a6cc7ed22d64db9698417d1cb3e3b34a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/clevercsv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/clevercsv/default.nix b/pkgs/development/python-modules/clevercsv/default.nix
index 4fe573c00257..a41621896426 100644
--- a/pkgs/development/python-modules/clevercsv/default.nix
+++ b/pkgs/development/python-modules/clevercsv/default.nix
@@ -84,6 +84,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/alan-turing-institute/CleverCSV";
     changelog = "https://github.com/alan-turing-institute/CleverCSV/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
+    broken = lib.versionAtLeast chardet.version "6";
     maintainers = with lib.maintainers; [ hexa ];
   };
 }
