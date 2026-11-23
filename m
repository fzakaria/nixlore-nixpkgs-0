From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] home-assistant-custom-components.uix: 9.0.0 -> 9.1.0
Date: Mon, 23 Nov 2026 23:07:51 +0000
Message-ID: <592317.patch.9ae4438c775c@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/9ae4438c775c4682af4455b4817d5d50cae3450a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lint-Free-Technology/uix/compare/v9.0.0...v9.1.0

Changelog: https://github.com/Lint-Free-Technology/uix/releases/tag/v9.1.0
---
 .../home-assistant/custom-components/uix/package.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/uix/package.nix b/pkgs/servers/home-assistant/custom-components/uix/package.nix
index b1fe6d3efb52..38e368fd324e 100644
--- a/pkgs/servers/home-assistant/custom-components/uix/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/uix/package.nix
@@ -13,19 +13,19 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "Lint-Free-Technology";
   domain = "uix";
-  version = "9.0.0";
+  version = "9.1.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "uix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zhve7CSVqTUyOPk8dJCqN9DuZJHdwurLrAfhdx6YDjI=";
+    hash = "sha256-wnCXc3GhbVuUijvvDhCvs6tU0usXv4k7qTBY1uIkArA=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "uix-${finalAttrs.version}-npm-deps";
-    hash = "sha256-9pQIECBd2fMa1qJLGmGsrKoonzHxqAxpRVogwgaLJBQ=";
+    hash = "sha256-qRPQg61FIUhuxGDgk8NnqKAiRQ9m4FANzXyS+O+qskQ=";
   };
 
   nativeBuildInputs = [
