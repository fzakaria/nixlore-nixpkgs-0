From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ls-lint: 2.3.1 -> 2.3.2
Date: Tue, 10 Nov 2026 09:16:20 +0000
Message-ID: <586009.patch.741ec64ab86a@nixpkgs.nixlore.dev>
In-Reply-To: <586009@nixpkgs.nixlore.dev>
References: <586009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586009/commits/741ec64ab86a4d42fa7d40b3dc12e87931c7bb75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/ls-lint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/ls-lint/package.nix b/pkgs/by-name/ls/ls-lint/package.nix
index 7e17fee8c625..28878a129adb 100644
--- a/pkgs/by-name/ls/ls-lint/package.nix
+++ b/pkgs/by-name/ls/ls-lint/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ls-lint";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
     owner = "loeffel-io";
     repo = "ls-lint";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-kwZvpZaiS58UFE+qncQ370E8bnEuzQACK0FOAYlJwV0=";
+    sha256 = "sha256-PlWYTwMTu5rffBuynUWExtxSV6BLNz4qox4caiWs7kw=";
   };
 
-  vendorHash = "sha256-XbYfHgpZCGv6w/55dGiFcYTQ36f0n3w8XwnC7wIUFro=";
+  vendorHash = "sha256-UN8UpUph9SOGfdrxr9CfvQULBphG3mR5DJ06EHN+J5k=";
 
   meta = {
     description = "Extremely fast file and directory name linter";
