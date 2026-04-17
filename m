From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acpica-tools: Add changelog link
Date: Fri, 17 Apr 2026 16:34:54 +0000
Message-ID: <510961.patch.deb52d935dbe@nixpkgs.nixlore.dev>
In-Reply-To: <510961@nixpkgs.nixlore.dev>
References: <510961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510961/commits/deb52d935dbe038489fcb494c080c916cd5ba34d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ac/acpica-tools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ac/acpica-tools/package.nix b/pkgs/by-name/ac/acpica-tools/package.nix
index 4f3420a991d8..3c7deac347fa 100644
--- a/pkgs/by-name/ac/acpica-tools/package.nix
+++ b/pkgs/by-name/ac/acpica-tools/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://www.acpica.org/";
     description = "ACPICA Tools";
+    changelog = "https://github.com/acpica/acpica/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [
       iasl
       gpl2Only
