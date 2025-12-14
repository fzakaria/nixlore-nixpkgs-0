From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] gopass: remove `versionCheckProgramArg`
Date: Sun, 14 Dec 2025 02:56:00 +0000
Message-ID: <470593.patch.90477d5f53fd@nixpkgs.nixlore.dev>
In-Reply-To: <470593@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593/commits/90477d5f53fd35c5be880a107c6e5d5223d3634f
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index e22d472a5d6b..7f9bbea39498 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -75,7 +75,6 @@ buildGoModule (finalAttrs: {
     versionCheckHook
     gitMinimal
   ];
-  versionCheckProgramArg = "--version";
 
   passthru = {
     inherit wrapperPath;
