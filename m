From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geminicommit: correct version in comments
Date: Sun, 25 Jan 2026 14:41:17 +0000
Message-ID: <483657.patch.2baeb387d104@nixpkgs.nixlore.dev>
In-Reply-To: <483657@nixpkgs.nixlore.dev>
References: <483657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483657/commits/2baeb387d104e8623b9e61310b6c8f1668d74d1d
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was mistakenly rewritten by nixpkgs-update in previous bot updates.
---
 pkgs/by-name/ge/geminicommit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geminicommit/package.nix b/pkgs/by-name/ge/geminicommit/package.nix
index 92e19bd3d19c..cad18ba4b39a 100644
--- a/pkgs/by-name/ge/geminicommit/package.nix
+++ b/pkgs/by-name/ge/geminicommit/package.nix
@@ -29,8 +29,8 @@ buildGoModule (finalAttrs: {
       cmd = finalAttrs.meta.mainProgram;
       goDefaultCmd = finalAttrs.pname;
     in
-    # The official github released binary is renamed since v0.7.0,
-    # see: https://github.com/tfkhdyt/geminicommit/releases/tag/v0.7.0
+    # The official github released binary is renamed since v0.4.1,
+    # see: https://github.com/tfkhdyt/geminicommit/releases/tag/v0.4.1
     # Here we link the old name (which is also the `go build` default name)
     # for backward compatibility:
     ''
