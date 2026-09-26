From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/51] paperclip: 0.3.1-unstable-2026-10-22 -> 0.3.1-unstable-2026-10-23
Date: Sat, 26 Sep 2026 21:01:18 +0000
Message-ID: <567242.patch.c56243d0549f@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/c56243d0549f4a36b3edf72b6b0330c6d7844467
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pick up the declarative claude_local adapter contract (caniko/paperclip#8).
The source change is TypeScript and docs only; Cargo.lock and the pnpm
lock are unchanged.
---
 pkgs/by-name/pa/paperclip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index bc9d11dcb5d9..a1535a45df55 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -28,13 +28,13 @@
   wget,
 }:
 let
-  version = "0.3.1-unstable-2026-10-22";
+  version = "0.3.1-unstable-2026-10-23";
   # Draft packaging source. Replace with a paperclipai release before merging.
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "d45237efab0e25515ab961f3abf88d4e83902a6b";
-    hash = "sha256-HZ9AJolMyEz/lIVC3Z7u8JIICb81fWAM5VbnM0Dk9kQ=";
+    rev = "d61b34c87f4df4634ee32c57df7bdfc53fa8f80e";
+    hash = "sha256-Tazo8BWmccwk3I2fJnUcBx1foKUBRnqY9Bu76V6m+LA=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
