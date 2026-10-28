From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.auth-github: 0.0.1 -> 0.0.2
Date: Wed, 28 Oct 2026 22:43:10 +0000
Message-ID: <580267.patch.b4e38925b0a7@nixpkgs.nixlore.dev>
In-Reply-To: <580267@nixpkgs.nixlore.dev>
References: <580267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580267/commits/b4e38925b0a70cd61254884dc9f24d9d09475d64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/auth-github/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/auth-github/package.nix b/pkgs/by-name/op/openbao/plugins/auth-github/package.nix
index d2ed6ad64d24..90925a1c5bb7 100644
--- a/pkgs/by-name/op/openbao/plugins/auth-github/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/auth-github/package.nix
@@ -8,19 +8,19 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "auth-github";
   pluginType = "auth";
   pluginName = "github";
-  version = "0.0.1";
+  version = "0.0.2";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "auth-github-v${finalAttrs.version}";
-    hash = "sha256-/1xK+hRkXVtJPpW/Pt4wymxM7Zomtz5h8IxKoASCZVM=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
     # The vendored tree has paths that only differ in case, which
     # collide on case-insensitive filesystems.
     postFetch = "rm -rf $out/vendor";
   };
 
-  vendorHash = "sha256-+3bNB7Vk4kMili03MOSS536OezxmM5GRL/NhccI9F1k=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao auth plugin to authenticate using GitHub credentials";
