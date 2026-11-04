From: "Klowor2002" <135184885+Klowor2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] voiceio: format package.nix with nixfmt
Date: Wed, 04 Nov 2026 11:32:17 +0000
Message-ID: <583154.patch.d972099eade1@nixpkgs.nixlore.dev>
In-Reply-To: <583154@nixpkgs.nixlore.dev>
References: <583154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583154/commits/d972099eade10cc1fc371049fc4349816d3e8667
X-GitHub-Login: Klowor2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the failing treefmt check on PR #583154; no functional change.
---
 pkgs/by-name/vo/voiceio/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
index 9816a02e0dfa..4c41457c68e5 100644
--- a/pkgs/by-name/vo/voiceio/package.nix
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -40,9 +40,7 @@ let
 
   # The IBus engine and the AppIndicator tray run under an interpreter that
   # has PyGObject; voiceio finds it through VOICEIO_SYSTEM_PYTHON.
-  systemPython = python3Packages.python.withPackages (
-    ps: runtimeDeps ++ [ ps.pygobject3 ]
-  );
+  systemPython = python3Packages.python.withPackages (ps: runtimeDeps ++ [ ps.pygobject3 ]);
 in
 python3Packages.buildPythonApplication rec {
   pname = "python-voiceio";
