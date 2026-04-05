From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urwid: 4.0.11 -> 5.2.1
Date: Sun, 05 Apr 2026 00:05:48 +0000
Message-ID: <506794.patch.371afab40458@nixpkgs.nixlore.dev>
In-Reply-To: <506794@nixpkgs.nixlore.dev>
References: <506794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506794/commits/371afab404585d5a3df7f4fb21c379dbe171b36d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urwid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
index 3a382025bffb..b1cf5c11c0e7 100644
--- a/pkgs/development/python-modules/urwid/default.nix
+++ b/pkgs/development/python-modules/urwid/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "urwid";
-  version = "4.0.11";
+  version = "5.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "urwid";
     repo = "urwid";
     tag = version;
-    hash = "sha256-wo2UkV+4SpjC9HGiEfoykWrS6dwPQLkVWnDjvqZqktE=";
+    hash = "sha256-9OOD0qZ2MoLya8Pfx5PS554wmYaptR2RFqSrmvQM708=";
   };
 
   postPatch = ''
