From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electron_42-bin: mark as insecure
Date: Fri, 30 Oct 2026 23:12:03 +0000
Message-ID: <581175.patch.1b3ad304b74e@nixpkgs.nixlore.dev>
In-Reply-To: <581175@nixpkgs.nixlore.dev>
References: <581175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581175/commits/1b3ad304b74e91ed6bbdc13d844b8773eafb85d9
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron 42 is EOL.

(cherry picked from commit 7431ef92e32c9993535059245a4614188b39f5f7)
---
 pkgs/development/tools/electron/binary/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 99b2a4cb5a12..7a976ce07d5d 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -61,7 +61,7 @@ let
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     # https://www.electronjs.org/docs/latest/tutorial/electron-timelines
-    knownVulnerabilities = lib.optional (lib.versionOlder version "42.0.0") "Electron version ${version} is EOL";
+    knownVulnerabilities = lib.optional (lib.versionOlder version "43.0.0") "Electron version ${version} is EOL";
   };
 
   fetcher =
