From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocm-cli: 0.55.0 -> 0.56.0
Date: Thu, 10 Dec 2026 00:01:26 +0000
Message-ID: <600104.patch.66e0bc330392@nixpkgs.nixlore.dev>
In-Reply-To: <600104@nixpkgs.nixlore.dev>
References: <600104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600104/commits/66e0bc330392d0878f58b38a9e22b16c58714311
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocm-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
index 5958227d9c34..b6ab70fe023e 100644
--- a/pkgs/by-name/oc/ocm-cli/package.nix
+++ b/pkgs/by-name/oc/ocm-cli/package.nix
@@ -10,16 +10,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "ocm-cli";
-  version = "0.55.0";
+  version = "0.56.0";
 
   src = fetchFromGitHub {
     owner = "open-component-model";
     repo = "ocm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PszA853kMuklPRqBkc5Vp7NJFV8ykiJmTU2leqVweQo=";
+    hash = "sha256-7/ATxD7K4+iHwlh1xRvyQbGljJbXauc9Mec2UVV3BLY=";
   };
 
-  vendorHash = "sha256-yVoG2zVYu1PlupEd3tVhGgQcGdi5x+PDKgBNmdpMwiQ=";
+  vendorHash = "sha256-nTIB/j45M7JfznGb1chHEucYbA7qFtNyBFNATTy5McQ=";
 
   subPackages = [
     "cmds/ocm"
