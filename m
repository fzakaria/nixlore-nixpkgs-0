From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.readability: 0.1.1 -> 0.2.0
Date: Sun, 04 Oct 2026 05:12:09 +0000
Message-ID: <570064.patch.2249591f9e39@nixpkgs.nixlore.dev>
In-Reply-To: <570064@nixpkgs.nixlore.dev>
References: <570064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570064/commits/2249591f9e399c2435ca9f16a1720832c68f4772
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 5e2d0966bf3b..f32aab594676 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -126,12 +126,12 @@ in
 
   readability = buildStyle rec {
     name = "Readability";
-    version = "0.1.1";
+    version = "0.2.0";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "readability";
       rev = "v${version}";
-      hash = "sha256-5Y9v8QsZjC2w3/pGIcL5nBdhpogyJznO5IFa0s8VOOI=";
+      hash = "sha256-3IGEt42ifvv3kSunDsHu7dJov7Y2AWUDIob2luIu2ak=";
     };
     meta = {
       description = "Vale-compatible implementations of many popular \"readability\" metrics";
