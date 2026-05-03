From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbadger: 12.4 -> 13.2
Date: Sun, 03 May 2026 08:31:14 +0000
Message-ID: <516057.patch.13746b7d0d94@nixpkgs.nixlore.dev>
In-Reply-To: <516057@nixpkgs.nixlore.dev>
References: <516057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516057/commits/13746b7d0d94068e693a3e805dbdb79f8a3f4221
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pgbadger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/pgbadger/default.nix b/pkgs/tools/misc/pgbadger/default.nix
index a40067490fa8..17de3ebf1f7a 100644
--- a/pkgs/tools/misc/pgbadger/default.nix
+++ b/pkgs/tools/misc/pgbadger/default.nix
@@ -14,13 +14,13 @@
 
 buildPerlPackage rec {
   pname = "pgbadger";
-  version = "12.4";
+  version = "13.2";
 
   src = fetchFromGitHub {
     owner = "darold";
     repo = "pgbadger";
     tag = "v${version}";
-    hash = "sha256-an/BOkQsMkTXS0HywV1JWerS16HRbO1MHVleYhVqmBM=";
+    hash = "sha256-i2EamGk+urwTQNaiphJw0QIjLq/OpRdQzsR6ytaZc7k=";
   };
 
   postPatch = ''
