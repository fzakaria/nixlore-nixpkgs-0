From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openhue-cli: 0.25 -> 0.26
Date: Mon, 23 Nov 2026 21:38:57 +0000
Message-ID: <592282.patch.6638e61a63db@nixpkgs.nixlore.dev>
In-Reply-To: <592282@nixpkgs.nixlore.dev>
References: <592282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592282/commits/6638e61a63db7a8046199e6f10a3fc95360e9ad3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openhue-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openhue-cli/package.nix b/pkgs/by-name/op/openhue-cli/package.nix
index 9c09b00bc291..33ba8bed475e 100644
--- a/pkgs/by-name/op/openhue-cli/package.nix
+++ b/pkgs/by-name/op/openhue-cli/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "openhue-cli";
-  version = "0.25";
+  version = "0.26";
 
   src = fetchFromGitHub {
     owner = "openhue";
     repo = "openhue-cli";
     tag = finalAttrs.version;
-    hash = "sha256-2Bp07/FJZlAgeIxLjhlGunq+5/GCXWG1QuK/1J+2uCE=";
+    hash = "sha256-oMcxN4qfrmQZYs75Hrd/Lr4TuXGLQq+XlY8gmUezkQg=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-3nKSlJ+EiAiW/UhHRminZ0QIqMqKv7UBjsNBBR8uY1M=";
+  vendorHash = "sha256-Ha55ZFEmUSgyb3EPQV0hHKRdYdr3JUA8gKicSYlmVYo=";
 
   env.CGO_ENABLED = 0;
 
