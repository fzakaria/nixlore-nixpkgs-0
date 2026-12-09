From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.impersonation-notice: 1.2.5 -> 1.5.0
Date: Wed, 09 Dec 2026 15:03:28 +0000
Message-ID: <599871.patch.9446df5b5641@nixpkgs.nixlore.dev>
In-Reply-To: <599871@nixpkgs.nixlore.dev>
References: <599871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599871/commits/9446df5b56418ce01c46e385974361c4e0e509cf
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
