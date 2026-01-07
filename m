From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-common: 1.37.2-unstable-2025-12-15 -> 1.37.2-unstable-2026-01-07
Date: Wed, 07 Jan 2026 22:05:05 +0000
Message-ID: <477886.patch.3d5ce00c0db1@nixpkgs.nixlore.dev>
In-Reply-To: <477886@nixpkgs.nixlore.dev>
References: <477886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477886/commits/3d5ce00c0db118a95d5fd9d69672c307042e48a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-common/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index 092ab62a40ae..0cf7b916d11a 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "dbt-common";
-  version = "1.37.2-unstable-2025-12-15";
+  version = "1.37.2-unstable-2026-01-07";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-common";
-    rev = "88b14473573d0e4e8c3b02d6ee573d346c84b0db"; # They don't tag releases
-    hash = "sha256-NnuYga3pHo0dIg6nr15DQINskF1bkKGfWXcUaEK38Kc=";
+    rev = "c152c995e77eed72bc6b488f34728221aaa7fb0e"; # They don't tag releases
+    hash = "sha256-hdmW4jZMxJIZaffLD67QB7oRq7qxXMWjWIzkewb2CF4=";
   };
 
   build-system = [ hatchling ];
