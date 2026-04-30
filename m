From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/53] git-standard: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:37 +0000
Message-ID: <514908.patch.06b7c8aa2fe6@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/06b7c8aa2fe69299c7cc1a6596d252e509612f5d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-standup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-standup/package.nix b/pkgs/by-name/gi/git-standup/package.nix
index 3a5754047697..f0480c0b1f65 100644
--- a/pkgs/by-name/gi/git-standup/package.nix
+++ b/pkgs/by-name/gi/git-standup/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.3.2";
 
   src = fetchFromGitHub {
-    owner = "kamranahmedse";
+    owner = "nilbuild";
     repo = "git-standup";
     tag = finalAttrs.version;
     hash = "sha256-x7Z4w4UzshXYc25ag6HopRrKbP+/ELkFPdsUBaUE1vY=";
@@ -30,8 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Recall what you did on the last working day";
-    homepage = "https://github.com/kamranahmedse/git-standup";
-    changelog = "https://github.com/kamranahmedse/git-standup/releases/tag/${finalAttrs.version}";
+    homepage = "https://github.com/nilbuild/git-standup";
+    changelog = "https://github.com/nilbuild/git-standup/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
     platforms = lib.platforms.all;
