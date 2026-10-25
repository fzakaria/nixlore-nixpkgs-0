From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.spam-score: 1.0.0 -> 1.1.0
Date: Sun, 25 Oct 2026 10:13:56 +0000
Message-ID: <578735.patch.b667f5616ac0@nixpkgs.nixlore.dev>
In-Reply-To: <578735@nixpkgs.nixlore.dev>
References: <578735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578735/commits/b667f5616ac07d6ed1386d2adc2213ef34f82176
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..ce26f918e2ce 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -242,10 +242,10 @@ in
   });
   spam-score = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-spam-score";
-    version = "1.0.0";
+    version = "1.1.0";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/spam-score/${finalAttrs.version}";
-      hash = "sha256-JmT/r4Xhn9NiiAnPfya6EqWvpW3wpJFXjNpzmznMDcE=";
+      hash = "sha256-PBnvD8HZHY/hwFUwfdpCeflWOAvZSVRauaG0Zs9efAw=";
       extension = "zip";
       stripRoot = false;
     };
