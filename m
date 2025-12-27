From: "PedroBrantes" <58346706+PedroBrantes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gemini-cli: 0.22.2 -> 0.22.4
Date: Sat, 27 Dec 2025 15:28:52 +0000
Message-ID: <474579.patch.776341a9e3af@nixpkgs.nixlore.dev>
In-Reply-To: <474579@nixpkgs.nixlore.dev>
References: <474579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474579/commits/776341a9e3afe4e8b538974823a6e0cc26f4e0a0
X-GitHub-Login: pedrobrantes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 2 +-
 pkgs/by-name/ge/gemini-cli/package.nix | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 053b3248067b..7800400be7ef 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3830,7 +3830,7 @@
     githubId = 4546722;
   };
   brantes = {
-    name = "Pedro Brantes"
+    name = "Pedro Brantes";
     email = "contact@brantes.simplelogin.com";
     github = "pedrobrantes";
     githubId = 58346706;
diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 6840391be2ce..c35944a55473 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -14,16 +14,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "gemini-cli";
-  version = "0.22.2";
+  version = "0.22.4";
 
   src = fetchFromGitHub {
     owner = "google-gemini";
     repo = "gemini-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wVIGMkft/hamsuyJH+Ku8vIAZ2ITMfH9LqmtUIP8xN0=";
+    hash = "sha256-gYh8GpuBwkowdBNCYkh7w2MFSTw8xXYO4XbQBezzFlQ=";
   };
 
-  npmDepsHash = "sha256-gyv2yVTNPuwEiWDXfYr21wc+Sii5ac8nRE/04KkPmJg=";
+  npmDepsHash = "sha256-f5s2T+826rZU8IXe4fv26JiR3laPunbKeJSRnst6upw=";
 
   nativeBuildInputs = [
     jq
@@ -97,6 +97,7 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.asl20;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
     maintainers = with lib.maintainers; [
+      brantes
       xiaoxiangmoe
       FlameFlag
       taranarmo
