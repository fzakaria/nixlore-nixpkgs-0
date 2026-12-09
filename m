From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.93.0 -> 1.94.0
Date: Wed, 09 Dec 2026 07:37:58 +0000
Message-ID: <599723.patch.a39abc969b96@nixpkgs.nixlore.dev>
In-Reply-To: <599723@nixpkgs.nixlore.dev>
References: <599723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599723/commits/a39abc969b96b3247f709f70273a30e9eeaff46c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209073758.U0niL0IlRVWnziy0oSM_vxSiiKNs-RYD_tMs5Zia_Yw@z>

Diff: https://github.com/praetorian-inc/nerva/compare/v1.93.0...v1.94.0

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.94.0/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index ce164d68c7a0..f66f049b8741 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.93.0";
+  version = "1.94.0";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Crn6eQ27EgjtTh8bzPXK0+J6vqn/PsAQ8wSX0N9w7Po=";
+    hash = "sha256-TkfahxwYsPkDo7akTPeg5n8fMG0LC91tgSIwR18+S2k=";
   };
 
   vendorHash = "sha256-WZ3WVvxO0FJ3/VfH5jibgQZX1ktTs6K8O49A9WkjQ28=";
