From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.spam-score: 1.0.0 -> 1.1.2
Date: Sun, 29 Nov 2026 17:11:29 +0000
Message-ID: <595135.patch.52a6f8576d26@nixpkgs.nixlore.dev>
In-Reply-To: <595135@nixpkgs.nixlore.dev>
References: <595135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595135/commits/52a6f8576d26c02fdad7cea662b70c4407a9057a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..7933d52f8752 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -242,10 +242,10 @@ in
   });
   spam-score = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-spam-score";
-    version = "1.0.0";
+    version = "1.1.2";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/spam-score/${finalAttrs.version}";
-      hash = "sha256-JmT/r4Xhn9NiiAnPfya6EqWvpW3wpJFXjNpzmznMDcE=";
+      hash = "sha256-1+uWAfP/zqyTsOd6xnEnhlT07mjSdsS6wUBSPyYScB8=";
       extension = "zip";
       stripRoot = false;
     };
