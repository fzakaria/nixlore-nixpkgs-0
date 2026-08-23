From: "Mr. why" <silicalet@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] atomgit-cli: 0.5.0 -> 0.6.0
Date: Sun, 23 Aug 2026 15:24:12 +0000
Message-ID: <555775.patch.12739eff7fd4@nixpkgs.nixlore.dev>
In-Reply-To: <555775@nixpkgs.nixlore.dev>
References: <555775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555775/commits/12739eff7fd4fd6faa020107df46f6ea2086988a
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25c139e20144e4b87e650334819e00de203f79f2)
---
 pkgs/by-name/at/atomgit-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/at/atomgit-cli/package.nix b/pkgs/by-name/at/atomgit-cli/package.nix
index 39bcf62fbe39..c000c43195bf 100644
--- a/pkgs/by-name/at/atomgit-cli/package.nix
+++ b/pkgs/by-name/at/atomgit-cli/package.nix
@@ -14,12 +14,12 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "atomgit-cli";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchgit {
     url = "https://atomgit.com/hust-open-atom-club/atomgit-cli.git";
-    rev = "11f1ff216053bf47c0a3baaed6698c9222f1ce77";
-    hash = "sha256-ZvQ8S0f1jUfN48UE/U+JnTTrtoWYZfwhDPDBbKKLlC0=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-LBkozdOmNs3SbyUrwgim0pw4v3Irg44hH2lAsRdRpWk=";
   };
 
   vendorHash = "sha256-7K17JaXFsjf163g5PXCb5ng2gYdotnZ2IDKk8KFjNj0=";
@@ -36,7 +36,7 @@ buildGoModule (finalAttrs: {
     "-w"
     "-X atomgit.com/hust-open-atom-club/atomgit-cli/internal/version.Version=v${finalAttrs.version}"
     "-X atomgit.com/hust-open-atom-club/atomgit-cli/internal/version.Commit=${finalAttrs.src.rev}"
-    "-X atomgit.com/hust-open-atom-club/atomgit-cli/internal/version.BuildDate=2026-07-13T07:53:45Z"
+    "-X atomgit.com/hust-open-atom-club/atomgit-cli/internal/version.BuildDate=2026-07-18T16:40:02Z"
   ];
 
   nativeBuildInputs = [ makeWrapper ];
