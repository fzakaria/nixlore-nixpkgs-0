From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/29] home-assistant-custom-lovelace-modules.custom-brand-icons: 2026.08.0 -> 2026.08.2
Date: Fri, 14 Aug 2026 19:53:36 +0000
Message-ID: <552745.patch.83d74a54123a@nixpkgs.nixlore.dev>
In-Reply-To: <552745@nixpkgs.nixlore.dev>
References: <552745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552745/commits/83d74a54123a55390fbbbd90350048693ed7c0ae
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elax46/custom-brand-icons/compare/2026.08.0...2026.08.2

Changelog: https://github.com/elax46/custom-brand-icons/releases/tag/2026.08.2
---
 .../custom-lovelace-modules/custom-brand-icons/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
index 07b260dfb72e..c855e3d262f3 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "custom-brand-icons";
-  version = "2026.08.0";
+  version = "2026.08.2";
 
   src = fetchFromGitHub {
     owner = "elax46";
     repo = "custom-brand-icons";
     tag = finalAttrs.version;
-    hash = "sha256-4GegsGLLz/2QNC+DrkyPzIeVR4JLI4owFpJ4suUGo1k=";
+    hash = "sha256-2IiJTwTm7HzUl7/nic5Sask7gflNsxJRnKnlQ7stur8=";
   };
 
   npmDepsHash = "sha256-+Kn2WQ1MQMKTJ0He/k9NxUpoac9sB61zWRt2wha6c7g=";
