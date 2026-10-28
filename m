From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openhue-cli: 0.24 -> 0.25
Date: Wed, 28 Oct 2026 16:31:38 +0000
Message-ID: <580119.patch.de1311286f51@nixpkgs.nixlore.dev>
In-Reply-To: <580119@nixpkgs.nixlore.dev>
References: <580119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580119/commits/de1311286f51c8ea9128dc30cddc75127f9c6a10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openhue-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openhue-cli/package.nix b/pkgs/by-name/op/openhue-cli/package.nix
index 4938324559b9..9c09b00bc291 100644
--- a/pkgs/by-name/op/openhue-cli/package.nix
+++ b/pkgs/by-name/op/openhue-cli/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "openhue-cli";
-  version = "0.24";
+  version = "0.25";
 
   src = fetchFromGitHub {
     owner = "openhue";
     repo = "openhue-cli";
     tag = finalAttrs.version;
-    hash = "sha256-E1SKaHBWw6I8OycH+XiGvdzjYP9YHnTUCUeRC5J8+bw=";
+    hash = "sha256-2Bp07/FJZlAgeIxLjhlGunq+5/GCXWG1QuK/1J+2uCE=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-HJ5GdCMVeO3Ve1U9j/GKmwN5VqPmeabQL9MhaSFPsSI=";
+  vendorHash = "sha256-3nKSlJ+EiAiW/UhHRminZ0QIqMqKv7UBjsNBBR8uY1M=";
 
   env.CGO_ENABLED = 0;
 
