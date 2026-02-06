From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse: 2025.12.0 -> 2025.12.1
Date: Fri, 06 Feb 2026 16:42:57 +0000
Message-ID: <487685.patch.776b4d687349@nixpkgs.nixlore.dev>
In-Reply-To: <487685@nixpkgs.nixlore.dev>
References: <487685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487685/commits/776b4d687349edb224eb383f9a75df129fcbeb80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://releases.discourse.org/changelog/v2025.12.1

No Gemfile update, see https://github.com/discourse/discourse/compare/v2025.12.0...v2025.12.1

fixes
- CVE-2025-68660
- CVE-2025-68659
- CVE-2025-68666
- CVE-2025-69218
- CVE-2025-69289
- CVE-2025-24742
- CVE-2025-68479
- CVE-2025-68662
- CVE-2025-23743
- CVE-2025-21865
- CVE-2025-68933
- CVE-2025-68934
- CVE-2025-66488
- CVE-2025-67723

(cherry picked from commit 4e8092775c7f9da7dd1debb0a6fa2cbf30326671)
---
 pkgs/servers/web-apps/discourse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index aff9abc5820d..c3d68f588251 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -53,13 +53,13 @@
 }:
 
 let
-  version = "2025.12.0";
+  version = "2025.12.1";
 
   src = fetchFromGitHub {
     owner = "discourse";
     repo = "discourse";
     rev = "v${version}";
-    sha256 = "sha256-zURRueaYWl1FqOI12H+S/ssMhN38nDuWRBqb579w6HQ=";
+    sha256 = "sha256-1s6ixKLlNd9osdG+qGIpo6kjEv3c/yDfJ6+APj6QQvM=";
   };
 
   ruby = ruby_3_3;
