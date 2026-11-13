From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tektoncd-cli: 0.46.2 -> 0.47.0
Date: Fri, 13 Nov 2026 22:19:09 +0000
Message-ID: <587864.patch.6aed97aff1ba@nixpkgs.nixlore.dev>
In-Reply-To: <587864@nixpkgs.nixlore.dev>
References: <587864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587864/commits/6aed97aff1ba6789b31d96ba77d4de756c37d431
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tektoncd-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tektoncd-cli/package.nix b/pkgs/by-name/te/tektoncd-cli/package.nix
index fbb41637ab76..4845aa7a9e0a 100644
--- a/pkgs/by-name/te/tektoncd-cli/package.nix
+++ b/pkgs/by-name/te/tektoncd-cli/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tektoncd-cli";
-  version = "0.46.2";
+  version = "0.47.0";
 
   src = fetchFromGitHub {
     owner = "tektoncd";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-5uES0CjoE++ZXRtGD0JM+yD5gIGB8wC++kEw0hbWhgU=";
+    sha256 = "sha256-stGlYEqtnviClwQQlGFWP6bFbOVzCb4F0vuQZ3/DnWs=";
   };
 
   vendorHash = null;
