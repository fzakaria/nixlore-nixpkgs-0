From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] percollate: 4.2.3 -> 4.3.0
Date: Fri, 29 Aug 2025 02:52:35 +0000
Message-ID: <438102.patch.999f8dab002d@nixpkgs.nixlore.dev>
In-Reply-To: <438102@nixpkgs.nixlore.dev>
References: <438102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438102/commits/999f8dab002dd9e79d26cbc70fe40eef87d66197
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/percollate/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/percollate/package.nix b/pkgs/by-name/pe/percollate/package.nix
index 2b7c761ae05c..4578bbd8554d 100644
--- a/pkgs/by-name/pe/percollate/package.nix
+++ b/pkgs/by-name/pe/percollate/package.nix
@@ -8,21 +8,21 @@
 
 buildNpmPackage rec {
   pname = "percollate";
-  version = "4.2.3";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "danburzo";
     repo = "percollate";
     rev = "v${version}";
-    hash = "sha256-JpdSEockALXtuuMMi5mgD5AXcayojyK0qMMWF+XFfZE=";
+    hash = "sha256-nu72jkqGt2ntlCxKptRlfTTd3SAVlv/QPTwkIUpVd2g=";
   };
 
-  npmDepsHash = "sha256-qWu1YYi4ddpAUtbDxF4YA8OO6BLZ6gfeb4pw0n9BaZw=";
+  npmDepsHash = "sha256-O74AVF3PwLzkWPAqTmfsxPefevvv3VRIstb0OI2/bQ0=";
 
   dontNpmBuild = true;
 
   # Dev dependencies include an unnecessary Java dependency (epubchecker)
-  # https://github.com/danburzo/percollate/blob/v4.2.3/package.json#L40
+  # https://github.com/danburzo/percollate/blob/v4.3.0/package.json#L40
   npmInstallFlags = [ "--omit=dev" ];
 
   nativeBuildInputs = [ makeWrapper ];
