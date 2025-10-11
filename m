From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/90] nixos/mongodb: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:25 +0000
Message-ID: <450933.patch.f5660e8207e9@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/f5660e8207e91f4a9589bd38ebe6968a9cdbdef4
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mongodb.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
index 1eba6fdc60af..0b1be3020f0d 100644
--- a/nixos/modules/services/databases/mongodb.nix
+++ b/nixos/modules/services/databases/mongodb.nix
@@ -80,13 +80,13 @@ in
       };
 
       dbpath = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/db/mongodb";
         description = "Location where MongoDB stores its files";
       };
 
       pidFile = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/run/mongodb.pid";
         description = "Location of MongoDB pid file";
       };
