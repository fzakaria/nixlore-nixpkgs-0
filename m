From: "Olivier Amacker" <olivier.amacker@netplus.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carapace: 1.8.1 -> 1.8.2
Date: Tue, 03 Nov 2026 21:47:14 +0000
Message-ID: <582839.patch.665a9f043f5f@nixpkgs.nixlore.dev>
In-Reply-To: <582839@nixpkgs.nixlore.dev>
References: <582839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582839/commits/665a9f043f5f99bb51bb7a771a3cfb6f40d464d9
X-GitHub-Login: MadeInShineA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carapace/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/carapace/package.nix b/pkgs/by-name/ca/carapace/package.nix
index 4badf53ccf83..31185342afaf 100644
--- a/pkgs/by-name/ca/carapace/package.nix
+++ b/pkgs/by-name/ca/carapace/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "carapace";
-  version = "1.8.1";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "carapace-sh";
     repo = "carapace-bin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s/mPabd8JXrGjkeEDK/KU6/DyeLUnze5rPXT9By/HE0=";
+    hash = "sha256-BdXQGFqqcsOmPvM9kf+lwXKQkmT6Jr4jua5ivovTVZg=";
   };
 
-  vendorHash = "sha256-DcVTWwwQdQr89drvvPGBzWfZ5gV5FIe2xP+mpgWtzJY=";
+  vendorHash = "sha256-Kc5kecKPUOPK6bTnFxe9gtey5LobK8h0hgkJEENI7ek=";
 
   proxyVendor = true;
 
@@ -42,6 +42,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Multi-shell multi-command argument completer";
     homepage = "https://carapace.sh/";
+    changelog = "https://github.com/carapace-sh/carapace-bin/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ mimame ];
     license = lib.licenses.mit;
     mainProgram = "carapace";
