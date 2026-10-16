From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/37] home-assistant-custom-components.cover_time_based: 4.13.0 -> 4.14.1
Date: Fri, 16 Oct 2026 21:01:58 +0000
Message-ID: <574983.patch.df6d7684ce6e@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/df6d7684ce6e25423fe4397b46ec8ac38e080124
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sese-Schneider/ha-cover-time-based/compare/v4.13.0...v4.14.1

Changelog: https://github.com/Sese-Schneider/ha-cover-time-based/blob/v4.14.1/CHANGELOG.md
---
 .../custom-components/cover_time_based/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix b/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
index 366b92014de8..7d03ae732a34 100644
--- a/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "Sese-Schneider";
   domain = "cover_time_based";
-  version = "4.13.0";
+  version = "4.14.1";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "ha-cover-time-based";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J5yTdjJTIOzq5miC5GpLshMAkklEYnajEyPN4AyyHIU=";
+    hash = "sha256-v0vfVUNkyjMJfVLRv7uTFwXlvDR56vclCbBs7YWW2/Y=";
   };
 
   nativeCheckInputs = [
