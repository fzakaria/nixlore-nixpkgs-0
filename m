From: "kosoyyagent" <kosoyy99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] voiceio: nixfmt format
Date: Sat, 31 Oct 2026 00:32:22 +0000
Message-ID: <581201.patch.98a2cea73ca0@nixpkgs.nixlore.dev>
In-Reply-To: <581201@nixpkgs.nixlore.dev>
References: <581201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581201/commits/98a2cea73ca046b7c2f00f4fddd5ab81ef5c50a2
X-GitHub-Login: kosoyyagent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voiceio/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
index ac963ec1c33b..b0975460e691 100644
--- a/pkgs/by-name/vo/voiceio/package.nix
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -34,9 +34,7 @@ let
 
   # The IBus engine and the AppIndicator tray run under an interpreter that
   # has PyGObject; voiceio finds it through VOICEIO_SYSTEM_PYTHON.
-  systemPython = python3Packages.python.withPackages (
-    ps: runtimeDeps ++ [ ps.pygobject3 ]
-  );
+  systemPython = python3Packages.python.withPackages (ps: runtimeDeps ++ [ ps.pygobject3 ]);
 in
 python3Packages.buildPythonApplication rec {
   pname = "voiceio";
