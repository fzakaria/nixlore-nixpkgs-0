From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tome4: add iedame to maintainers
Date: Sun, 29 Nov 2026 15:18:22 +0000
Message-ID: <595080.patch.e068cbaf1a44@nixpkgs.nixlore.dev>
In-Reply-To: <595080@nixpkgs.nixlore.dev>
References: <595080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595080/commits/e068cbaf1a444c12747285847df3b39d5789d719
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a0e136cf3e52bfdd3fd2ca7739fd2ed4bcd23a6c)
---
 pkgs/by-name/to/tome4/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tome4/package.nix b/pkgs/by-name/to/tome4/package.nix
index ff56756a3d75..ef54373858b1 100644
--- a/pkgs/by-name/to/tome4/package.nix
+++ b/pkgs/by-name/to/tome4/package.nix
@@ -133,7 +133,10 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "tome4";
     homepage = "https://te4.org/";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ peterhoeg ];
+    maintainers = with lib.maintainers; [
+      iedame
+      peterhoeg
+    ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
