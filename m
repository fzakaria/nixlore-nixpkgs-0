From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tektoncd-cli: 0.47.0 -> 0.47.1
Date: Fri, 04 Dec 2026 10:08:53 +0000
Message-ID: <597447.patch.14e8c18cae74@nixpkgs.nixlore.dev>
In-Reply-To: <597447@nixpkgs.nixlore.dev>
References: <597447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597447/commits/14e8c18cae744b18c135f38e37f06064ac508ecd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tektoncd-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tektoncd-cli/package.nix b/pkgs/by-name/te/tektoncd-cli/package.nix
index 4845aa7a9e0a..fbe02eedc734 100644
--- a/pkgs/by-name/te/tektoncd-cli/package.nix
+++ b/pkgs/by-name/te/tektoncd-cli/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tektoncd-cli";
-  version = "0.47.0";
+  version = "0.47.1";
 
   src = fetchFromGitHub {
     owner = "tektoncd";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-stGlYEqtnviClwQQlGFWP6bFbOVzCb4F0vuQZ3/DnWs=";
+    sha256 = "sha256-vVk7kURagk4ugz3QuQqhB3KY/i7PBqVHMP+InyA8VBA=";
   };
 
   vendorHash = null;
