From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/vikunja: path type
Date: Mon, 12 Oct 2026 16:17:52 +0000
Message-ID: <573265.patch.5a60813260b0@nixpkgs.nixlore.dev>
In-Reply-To: <573265@nixpkgs.nixlore.dev>
References: <573265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573265/commits/5a60813260b068d049f04c6b5fa9927896be37b7
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/vikunja.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
index 586361526cf4..eb445a043dc2 100644
--- a/nixos/modules/services/web-apps/vikunja.nix
+++ b/nixos/modules/services/web-apps/vikunja.nix
@@ -90,7 +90,7 @@ in
         description = "Database name.";
       };
       path = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/vikunja/vikunja.db";
         description = "Path to the sqlite3 database file.";
       };
