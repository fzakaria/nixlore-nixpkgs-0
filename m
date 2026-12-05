From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobsql: enable structuredAttrs
Date: Sat, 05 Dec 2026 19:12:17 +0000
Message-ID: <598063.patch.072797924585@nixpkgs.nixlore.dev>
In-Reply-To: <598063@nixpkgs.nixlore.dev>
References: <598063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598063/commits/072797924585481521a8995d9bf13ab85ee0dedc
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mobsql/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/mobsql/package.nix b/pkgs/by-name/mo/mobsql/package.nix
index af5db21d1715..7844e8b88e2f 100644
--- a/pkgs/by-name/mo/mobsql/package.nix
+++ b/pkgs/by-name/mo/mobsql/package.nix
@@ -32,6 +32,8 @@ buildGoModule (finalAttrs: {
     runHook postCheck
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "GTFS to SQLite import utility";
     longDescription = ''
