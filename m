From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.loguru-logging-intercept: 0.1.5 -> 0.1.7
Date: Sat, 08 Aug 2026 10:29:12 +0000
Message-ID: <550452.patch.69d0aeb03027@nixpkgs.nixlore.dev>
In-Reply-To: <550452@nixpkgs.nixlore.dev>
References: <550452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550452/commits/69d0aeb0302778fd5c1589bd981e232a80e61786
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/loguru-logging-intercept/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/loguru-logging-intercept/default.nix b/pkgs/development/python-modules/loguru-logging-intercept/default.nix
index f7176f2ad558..c659ddad26ab 100644
--- a/pkgs/development/python-modules/loguru-logging-intercept/default.nix
+++ b/pkgs/development/python-modules/loguru-logging-intercept/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "loguru-logging-intercept";
-  version = "0.1.5";
+  version = "0.1.7";
   pyproject = true;
 
   # no tags on git
   src = fetchPypi {
     pname = "loguru_logging_intercept";
     inherit (finalAttrs) version;
-    hash = "sha256-WBA4vxMQ+7Bs2kivvTc+crvAHVHE3wWPSQgat6fF+YQ=";
+    hash = "sha256-5QnIqK1qf0Es6tmw9qsqP1jgtO8PE330IUiJtl3TTu4=";
   };
 
   build-system = [ setuptools ];
