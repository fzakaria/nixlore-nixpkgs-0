From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/90] nixos/firebird: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:49 +0000
Message-ID: <450933.patch.1fdc8c47c662@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/1fdc8c47c662f62a998e10942671961fdf4e0d3a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/firebird.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/firebird.nix b/nixos/modules/services/databases/firebird.nix
index cd129d0aa75a..aa8fb6bdcb21 100644
--- a/nixos/modules/services/databases/firebird.nix
+++ b/nixos/modules/services/databases/firebird.nix
@@ -69,7 +69,7 @@ in
 
       baseDir = lib.mkOption {
         default = "/var/lib/firebird";
-        type = lib.types.str;
+        type = lib.types.path;
         description = ''
           Location containing data/ and system/ directories.
           data/ stores the databases, system/ stores the password database security2.fdb.
