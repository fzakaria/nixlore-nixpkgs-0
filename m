From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] whisparr_3: set AssemblyConfiguration to eros
Date: Fri, 20 Nov 2026 23:43:17 +0000
Message-ID: <591073.patch.c4e7cce7ceb3@nixpkgs.nixlore.dev>
In-Reply-To: <591073@nixpkgs.nixlore.dev>
References: <591073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591073/commits/c4e7cce7ceb34dc74333dc8e0b00854fca509764
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
index 81d497c53d02..eb88280eea87 100644
--- a/pkgs/by-name/wh/whisparr_3/package.nix
+++ b/pkgs/by-name/wh/whisparr_3/package.nix
@@ -86,7 +86,7 @@ buildDotnetModule (finalAttrs: {
   executables = [ "Whisparr" ];
 
   dotnetFlags = [
-    "--property:AssemblyConfiguration=release"
+    "--property:AssemblyConfiguration=eros"
     "--property:AssemblyVersion=${finalAttrs.versionForDotnet}"
     "--property:Copyright=Copyright whisparr.com (${finalAttrs.meta.license.fullName})"
     "--property:EnableAnalyzers=false"
