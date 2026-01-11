From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.whoisdomain: 1.20250929.1 -> 1.20260106.1
Date: Sun, 11 Jan 2026 09:34:19 +0000
Message-ID: <478964.patch.3ecea50d4e2f@nixpkgs.nixlore.dev>
In-Reply-To: <478964@nixpkgs.nixlore.dev>
References: <478964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478964/commits/3ecea50d4e2f17c36f63ef59dceb4d5b4910f7d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whoisdomain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whoisdomain/default.nix b/pkgs/development/python-modules/whoisdomain/default.nix
index 5d3db83e24ac..c990f0984efe 100644
--- a/pkgs/development/python-modules/whoisdomain/default.nix
+++ b/pkgs/development/python-modules/whoisdomain/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "whoisdomain";
-  version = "1.20250929.1";
+  version = "1.20260106.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mboot-github";
     repo = "WhoisDomain";
     tag = version;
-    hash = "sha256-dyppd/6cBIkiiGm4S3khaNZ2DDyRrxWjeMqGYOMZ9YM=";
+    hash = "sha256-OQlOqDmBhqHVFs6U3lC1EryNu4UEi8fzKERkOE3uBaw=";
   };
 
   build-system = [ hatchling ];
