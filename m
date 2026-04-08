From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqtt-randompub: 0.4.0 -> 0.5.1
Date: Wed, 08 Apr 2026 19:11:35 +0000
Message-ID: <508036.patch.81525544555a@nixpkgs.nixlore.dev>
In-Reply-To: <508036@nixpkgs.nixlore.dev>
References: <508036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508036/commits/81525544555a7179bad90e46991a180cf58c2597
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fabaff/mqtt-randompub/compare/0.4.0...0.5.1

Changelog: https://github.com/fabaff/mqtt-randompub/blob/refs/tags/0.5.1/ChangeLog
---
 pkgs/by-name/mq/mqtt-randompub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mq/mqtt-randompub/package.nix b/pkgs/by-name/mq/mqtt-randompub/package.nix
index d94dbb90c937..1e97d6bda362 100644
--- a/pkgs/by-name/mq/mqtt-randompub/package.nix
+++ b/pkgs/by-name/mq/mqtt-randompub/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "mqtt-randompub";
-  version = "0.4.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabaff";
     repo = "mqtt-randompub";
     tag = finalAttrs.version;
-    hash = "sha256-6R40dEJSi3i2UxJNXLk+GWA/iykzbGVLFccF8ncymKw=";
+    hash = "sha256-L59wqMAw+/ZERGwq+Iyw+qGE+W6WQP0HtrZH36sJUKo=";
   };
 
   build-system = with python3.pkgs; [ hatchling ];
