From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.logging-journald: 0.6.7 -> 0.6.11
Date: Mon, 11 May 2026 05:08:46 +0000
Message-ID: <518929.patch.96abe11f6304@nixpkgs.nixlore.dev>
In-Reply-To: <518929@nixpkgs.nixlore.dev>
References: <518929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518929/commits/96abe11f6304987d396e60775bc10386f9be04b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logging-journald/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/logging-journald/default.nix b/pkgs/development/python-modules/logging-journald/default.nix
index 5117e730c768..4eb3d72de464 100644
--- a/pkgs/development/python-modules/logging-journald/default.nix
+++ b/pkgs/development/python-modules/logging-journald/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "logging-journald";
-  version = "0.6.7";
+  version = "0.6.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "logging-journald";
     tag = version;
-    hash = "sha256-RQ9opkAOZfhYuqOXJ2Mtnig8soL+lCveYH2YdXL1AGM=";
+    hash = "sha256-L68Trq4dii25sYr3Fm2aU8w9nzpkU2F6t3OeNnny0mE=";
   };
 
   nativeBuildInputs = [ poetry-core ];
