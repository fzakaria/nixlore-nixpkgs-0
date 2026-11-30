From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] didder: enable structuredAttrs
Date: Mon, 30 Nov 2026 11:46:34 +0000
Message-ID: <595528.patch.dbdad17c96d5@nixpkgs.nixlore.dev>
In-Reply-To: <595528@nixpkgs.nixlore.dev>
References: <595528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595528/commits/dbdad17c96d5746a19d41e37a8df2959dcaff3eb
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/didder/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/didder/package.nix b/pkgs/by-name/di/didder/package.nix
index f1f5fdae47e9..a2fea47a8ea8 100644
--- a/pkgs/by-name/di/didder/package.nix
+++ b/pkgs/by-name/di/didder/package.nix
@@ -29,6 +29,8 @@ buildGoModule (finalAttrs: {
     gzip -c didder.1 > $out/share/man/man1/didder.1.gz
   '';
 
+  __structuredAttrs = true;
+
   meta = finalAttrs.src.meta // {
     description = "Extensive, fast, and accurate command-line image dithering tool";
     license = lib.licenses.gpl3;
