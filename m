From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytdownloader: 4.1.0 -> 4.2.0
Date: Wed, 25 Nov 2026 18:31:31 +0000
Message-ID: <593214.patch.820096625e53@nixpkgs.nixlore.dev>
In-Reply-To: <593214@nixpkgs.nixlore.dev>
References: <593214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593214/commits/820096625e537381541fb7f5748d1332d72fb3e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytdownloader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
index dc4aadcbaf67..6c349d543a2e 100644
--- a/pkgs/by-name/yt/ytdownloader/package.nix
+++ b/pkgs/by-name/yt/ytdownloader/package.nix
@@ -14,16 +14,16 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "ytDownloader";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "aandrew-me";
     repo = "ytDownloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XuJki4PyBIwOhIjIiiebHNry/OFGkyfG7wnVay4dToM=";
+    hash = "sha256-u5uDb7xmzQ2LsSJ/P4yJx0BghfbPnOyLbFUP01hHch4=";
   };
 
-  npmDepsHash = "sha256-Pd52ytVwvrx+LmY67weqTWVWiIAdxkpTDnFVfN6VPc0=";
+  npmDepsHash = "sha256-edddVHofcHktEBwr9SURGTsfEOR0Gh9OG/ojHcijXK8=";
   makeCacheWritable = true;
 
   nativeBuildInputs = [
