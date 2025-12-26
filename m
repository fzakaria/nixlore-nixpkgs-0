From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg-semver: 0.40.0 -> 0.41.0
Date: Fri, 26 Dec 2025 11:30:07 +0000
Message-ID: <474312.patch.bedf6152a14a@nixpkgs.nixlore.dev>
In-Reply-To: <474312@nixpkgs.nixlore.dev>
References: <474312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474312/commits/bedf6152a14ad2772f2706e7133e521b7a668cb5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 942bd028b024c5cc0b69e9cfbf9f9935577c7b88)
---
 pkgs/servers/sql/postgresql/ext/pg-semver.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg-semver.nix b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
index 896f293ee830..1f598447f027 100644
--- a/pkgs/servers/sql/postgresql/ext/pg-semver.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
@@ -8,13 +8,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg-semver";
-  version = "0.40.0";
+  version = "0.41.0";
 
   src = fetchFromGitHub {
     owner = "theory";
     repo = "pg-semver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9f+QuGupjTUK3cQk7DFDrL7MOIwDE9SAUyVZ9RfrdDM=";
+    hash = "sha256-b/fXPOPjjwSAy4GlyHjZsPVFEvdYYO4qkwFAfrmY+OE=";
   };
 
   passthru.tests = {
