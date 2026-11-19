From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] php85: 8.5.12 -> 8.5.13
Date: Thu, 19 Nov 2026 14:14:22 +0000
Message-ID: <590475.patch.bf4f91b56eba@nixpkgs.nixlore.dev>
In-Reply-To: <590475@nixpkgs.nixlore.dev>
References: <590475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590475/commits/bf4f91b56ebac700393fb8fb54917ca39ff8d760
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://www.php.net/ChangeLog-8.php#8.5.13

CVE-2026-129496
CVE-2026-129289
CVE-2026-129292
CVE-2026-129291
CVE-2026-128090
CVE-2026-126714
CVE-2026-115560
CVE-2026-129481
CVE-2026-15353
CVE-2026-129506
CVE-2026-128064
CVE-2026-127960
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 4a3eff94c9b8..df4cbfad0c42 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -85,8 +85,8 @@ in
     hash = "sha256-sjqhvlt0YprWJP0BNlwOTfbYh4RzmD8zc0lDPvNJwfc=";
   };
   php85 = mkPhp {
-    version = "8.5.12";
-    hash = "sha256-/7YO3EN87WO1E35JhNs3moERxQBJxxFRDYuVgnfvwag=";
+    version = "8.5.13";
+    hash = "sha256-R9UMNgFnhKSnHwGc17+inDHkvg3iLT+gYJWygKYpni8=";
   };
   php86 = mkPhp rec {
     version = "8.6.0RC4";
