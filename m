From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] home-assistant-custom-components.bodymiscale: 2026.10.2 -> 2026.10.3
Date: Fri, 23 Oct 2026 20:24:23 +0000
Message-ID: <578029.patch.09fc33a2a836@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/09fc33a2a836fa7f21a4a8a0d5b02b3c8f407f18
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dckiller51/bodymiscale/compare/2026.10.2...2026.10.3
---
 .../home-assistant/custom-components/bodymiscale/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
index 4778c2c0a343..7b0ce2678f8f 100644
--- a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "dckiller51";
   domain = "bodymiscale";
-  version = "2026.10.2";
+  version = "2026.10.3";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     rev = version;
-    hash = "sha256-oj9UT05Rt0SVE5Oxbes8MRLZ7JJ7OtOtuYQx7qXg+6Y=";
+    hash = "sha256-jy/KUSJi4jlnOXeBJVGzu6fMTugDJctC2R4uEHjLY0g=";
   };
 
   dependencies = [
