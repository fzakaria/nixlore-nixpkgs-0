From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gotenberg: 8.34.0 -> 8.35.0
Date: Fri, 13 Nov 2026 17:16:19 +0000
Message-ID: <587767.patch.f19b7006954e@nixpkgs.nixlore.dev>
In-Reply-To: <587767@nixpkgs.nixlore.dev>
References: <587767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587767/commits/f19b7006954ebcae6d5c72039674a00539cbc95d
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31a38a0796e3f3815a43313dd317cf81321b3edd)
---
 pkgs/by-name/go/gotenberg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index 1f1ebbe5b267..65a2e7db9fca 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -24,7 +24,7 @@ let
 in
 buildGo126Module (finalAttrs: {
   pname = "gotenberg";
-  version = "8.34.0";
+  version = "8.35.0";
 
   outputs = [
     "out"
@@ -35,10 +35,10 @@ buildGo126Module (finalAttrs: {
     owner = "gotenberg";
     repo = "gotenberg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HFRymNfhQOBzXBWZhiujr8sn4m/hpfjcBGg/3/C67DU=";
+    hash = "sha256-Fdk+bweaaw60RSEwKNjEa73bgcwwUPj0WP8SS01WMaw=";
   };
 
-  vendorHash = "sha256-njyxP+1S1ebaF9xJ1kBL9HrTWMTdEhu8MwUF6FYKHvs=";
+  vendorHash = "sha256-QkdwzKsmD8XkXgJvAA+H4L6QQSh9BatIgbk0loVsEGA=";
 
   postPatch = ''
     find ./pkg -name '*_test.go' -exec sed -i -e 's#/tests#${finalAttrs.src}#g' {} \;
