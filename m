From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/53] mopidy: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:44 +0000
Message-ID: <514908.patch.17cc18cc7010@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/17cc18cc7010aac7e299bd84d096c80944bcea09
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/tidal.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/tidal.nix b/pkgs/applications/audio/mopidy/tidal.nix
index 8b99c3288729..7893a104579d 100644
--- a/pkgs/applications/audio/mopidy/tidal.nix
+++ b/pkgs/applications/audio/mopidy/tidal.nix
@@ -11,7 +11,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "tehkillerbee";
+    owner = "EbbLabs";
     repo = "mopidy-tidal";
     tag = "v${finalAttrs.version}";
     hash = "sha256-1u1MMLtVNZkVhmUr5DW34TlJ2s/YGRKXjqi+SrtClR4=";
@@ -33,8 +33,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Mopidy extension for playing music from Tidal";
-    homepage = "https://github.com/tehkillerbee/mopidy-tidal";
-    changelog = "https://github.com/tehkillerbee/mopidy-tidal/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/EbbLabs/mopidy-tidal";
+    changelog = "https://github.com/EbbLabs/mopidy-tidal/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
