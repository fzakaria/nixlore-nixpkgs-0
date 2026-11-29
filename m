From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.impersonation-notice: 1.2.5 -> 1.5.0
Date: Sun, 29 Nov 2026 17:07:39 +0000
Message-ID: <595132.patch.43c0dece0140@nixpkgs.nixlore.dev>
In-Reply-To: <595132@nixpkgs.nixlore.dev>
References: <595132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595132/commits/43c0dece0140eda5de3ca286e398df2d33b7ffa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..034d1b645f88 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -128,10 +128,10 @@ in
   });
   impersonation-notice = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-impersonation-notice";
-    version = "1.2.5";
+    version = "1.5.0";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/impersonation-notice/${finalAttrs.version}";
-      hash = "sha256-BuE+51gOAMFAsfrRK8O+1SNJ2G/L1NQ9WBYZZq7tlko=";
+      hash = "sha256-kwr1QpANwpcrRkRCzdUeR7aDAXY7QrZokVDecLhsbwQ=";
       extension = "zip";
       stripRoot = false;
     };
