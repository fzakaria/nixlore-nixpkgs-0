From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] audit: 4.2 -> 4.2.1
Date: Thu, 30 Jul 2026 07:47:19 +0000
Message-ID: <547339.patch.7257f49bf5de@nixpkgs.nixlore.dev>
In-Reply-To: <547339@nixpkgs.nixlore.dev>
References: <547339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547339/commits/7257f49bf5de02118bdb5729e8cce3e3bb912a19
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linux-audit/audit-userspace/compare/v4.2...v4.2.1

Changelog: https://github.com/linux-audit/audit-userspace/releases/tag/v4.2.1
(cherry picked from commit c391d0bec6e291bd4ea5f9856a0d0ec4b524fddb)
---
 pkgs/by-name/au/audit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 21abe380fdd2..722eb7039611 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -30,13 +30,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "audit";
-  version = "4.2";
+  version = "4.2.1";
 
   src = fetchFromGitHub {
     owner = "linux-audit";
     repo = "audit-userspace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-poldhsF+ccutCxK7KE/gYpxa1x3wUQJWoCwU6pGFj6A=";
+    hash = "sha256-W8VyeOYQGPAvvmQUe3F22u5ldWwIuxrVJ/sXyu0Qrl4=";
   };
 
   postPatch = ''
