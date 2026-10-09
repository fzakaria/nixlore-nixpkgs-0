From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubesec: 2.14.2 -> 2.15.0
Date: Fri, 09 Oct 2026 08:25:40 +0000
Message-ID: <572048.patch.46ece0f617b3@nixpkgs.nixlore.dev>
In-Reply-To: <572048@nixpkgs.nixlore.dev>
References: <572048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572048/commits/46ece0f617b35dd0f0752fd3969f52647d77241c
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/controlplaneio/kubesec/compare/v2.14.2...v2.15.0

Changelog: https://github.com/controlplaneio/kubesec/blob/v2.15.0/CHANGELOG.md
---
 pkgs/by-name/ku/kubesec/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ku/kubesec/package.nix b/pkgs/by-name/ku/kubesec/package.nix
index bbfdb5fd052e..f0cf6ea75c5e 100644
--- a/pkgs/by-name/ku/kubesec/package.nix
+++ b/pkgs/by-name/ku/kubesec/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "kubesec";
-  version = "2.14.2";
+  version = "2.15.0";
 
   src = fetchFromGitHub {
     owner = "controlplaneio";
     repo = "kubesec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4jVRd6XQekL4wMZ+Icoa2DEsTGzBISK2QPO+gu890kA=";
+    hash = "sha256-yWjSkIEh4KMTuPs4h/EfcRV2ChqAb0bUQesvmVVP3bA=";
   };
 
-  vendorHash = "sha256-6jXGc9tkqRTjzEiug8lGursPm9049THWlk8xY3pyVgo=";
+  vendorHash = "sha256-/3LyaHpchbuNTZ9ukLXAli7psfuqn79TDvw4TsJTqzc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
