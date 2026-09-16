From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-asset: nix-update-script needs version-regex
Date: Wed, 16 Sep 2026 20:53:49 +0000
Message-ID: <564022.patch.fdeb34b1106a@nixpkgs.nixlore.dev>
In-Reply-To: <564022@nixpkgs.nixlore.dev>
References: <564022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564022/commits/fdeb34b1106af81917e771559a0889719d770362
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-cloud-asset/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/google-cloud-asset/default.nix b/pkgs/development/python-modules/google-cloud-asset/default.nix
index 9e8c9995c8fb..bb9ff10d3b86 100644
--- a/pkgs/development/python-modules/google-cloud-asset/default.nix
+++ b/pkgs/development/python-modules/google-cloud-asset/default.nix
@@ -74,7 +74,7 @@ buildPythonPackage (finalAttrs: {
     skipBulkUpdate = true;
     updateScript = nix-update-script {
       extraArgs = [
-        "--version-regexp"
+        "--version-regex"
         "^google-cloud-asset: v([0-9.]+)"
       ];
     };
