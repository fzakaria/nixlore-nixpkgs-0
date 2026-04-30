From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/53] jellyfish-rpc: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:42 +0000
Message-ID: <514908.patch.4d88dc8e0fb7@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/4d88dc8e0fb7e8313234905f23410fcd42fd487c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-rpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-rpc/package.nix b/pkgs/by-name/je/jellyfin-rpc/package.nix
index e99c94cf431b..8163483638ee 100644
--- a/pkgs/by-name/je/jellyfin-rpc/package.nix
+++ b/pkgs/by-name/je/jellyfin-rpc/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.3.4";
 
   src = fetchFromGitHub {
-    owner = "Radiicall";
+    owner = "JustRadical";
     repo = "jellyfin-rpc";
     tag = finalAttrs.version;
     hash = "sha256-g4Vd++Q6rJS6nU1kR+7aItnhHc0jeFSU460iF6P1EEk=";
@@ -30,8 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Displays the content you're currently watching on Discord";
-    homepage = "https://github.com/Radiicall/jellyfin-rpc";
-    changelog = "https://github.com/Radiicall/jellyfin-rpc/releases/tag/${finalAttrs.version}";
+    homepage = "https://github.com/JustRadical/jellyfin-rpc";
+    changelog = "https://github.com/JustRadical/jellyfin-rpc/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "jellyfin-rpc";
