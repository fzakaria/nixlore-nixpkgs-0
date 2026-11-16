From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clickhouse-lts: 26.8.34.13-lts -> 26.8.37.168-lts
Date: Mon, 16 Nov 2026 16:06:27 +0000
Message-ID: <589078.patch.7f294d8ec24e@nixpkgs.nixlore.dev>
In-Reply-To: <589078@nixpkgs.nixlore.dev>
References: <589078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589078/commits/7f294d8ec24e414cc131aeddea22e87ca550195f
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-116366.
https://clickhouse.com/docs/whats-new/security-changelog#cve-2026-116366
---
 pkgs/by-name/cl/clickhouse/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index 0765a7eb4c06..814b3e0f01c2 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.8.34.13-lts";
-  rev = "e0cfed8d5e66d0e226afa2258a5956e3e22abff9";
-  hash = "sha256-hmO2a6AIc0wfmIu0g/f3O6GnR6W8KcEfco6tZtug5b0=";
+  version = "26.8.37.168-lts";
+  rev = "40e366b2afbe912fd1985c300b3ccaae2a2d5b54";
+  hash = "sha256-jr/xNxIhqmNgEBhVzMoXTBFIRR2H1AMLTMNfY8s7DL0=";
   lts = true;
 }
