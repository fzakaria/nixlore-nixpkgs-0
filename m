From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-7_0: 7.0.40 -> 7.0.43
Date: Wed, 16 Sep 2026 22:26:47 +0000
Message-ID: <564041.patch.dcc43dbee061@nixpkgs.nixlore.dev>
In-Reply-To: <564041@nixpkgs.nixlore.dev>
References: <564041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564041/commits/dcc43dbee061d299a11404cd68c676288f1bf115
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mongodb.com/docs/manual/release-notes/7.0-changelog/#7043-changelog

Fixes: CVE-2026-82052
Fixes: CVE-2026-82053
Fixes: CVE-2026-82054
Fixes: CVE-2026-82056
Fixes: CVE-2026-82058
Fixes: CVE-2026-82059
Fixes: CVE-2026-82060
Fixes: CVE-2026-82063
Fixes: CVE-2026-82064
Fixes: CVE-2026-82065
Fixes: CVE-2026-82066
Fixes: CVE-2026-82067
Fixes: CVE-2026-82068
Fixes: CVE-2026-82070
Fixes: CVE-2026-82074
Fixes: CVE-2026-82075
Fixes: CVE-2026-82076
(cherry picked from commit 516fcb2242a2ae4fdf7d4ab62b78514b8eddec79)
---
 pkgs/servers/nosql/mongodb/7.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
index 32b1c935c26b..0f9b5cc1ed15 100644
--- a/pkgs/servers/nosql/mongodb/7.0.nix
+++ b/pkgs/servers/nosql/mongodb/7.0.nix
@@ -21,8 +21,8 @@ let
 in
 buildMongoDB {
   inherit avxSupport;
-  version = "7.0.40";
-  hash = "sha256-0KDqI/tMxklGkOvXcehmufiWvmNrf8Jj2llCH91gNlw=";
+  version = "7.0.43";
+  hash = "sha256-NPFMX3FpuQjEyQgSvP3YF/UvmXGe34eMAuXAAUj9pso=";
   patches = [
     # ModuleNotFoundError: No module named 'mongo_tooling_metrics':
     # NameError: name 'SConsToolingMetrics' is not defined:
