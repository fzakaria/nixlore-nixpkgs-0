From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/90] nixos/graylog: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:36 +0000
Message-ID: <450933.patch.462fd48fe5c9@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/462fd48fe5c9a49d431ef4c0413b96f3916769b2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/graylog.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
index 299fb8b07168..eebfa100a98a 100644
--- a/nixos/modules/services/logging/graylog.nix
+++ b/nixos/modules/services/logging/graylog.nix
@@ -55,7 +55,7 @@ in
       };
 
       nodeIdFile = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/graylog/server/node-id";
         description = "Path of the file containing the graylog node-id";
       };
@@ -94,13 +94,13 @@ in
       };
 
       dataDir = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/graylog/data";
         description = "Directory used to store Graylog server state.";
       };
 
       messageJournalDir = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/graylog/data/journal";
         description = "The directory which will be used to store the message journal. The directory must be exclusively used by Graylog and must not contain any other files than the ones created by Graylog itself";
       };
