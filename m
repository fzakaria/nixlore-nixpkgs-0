From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/teams: fix execution day of comment
Date: Mon, 08 Jun 2026 21:04:16 +0000
Message-ID: <529663.patch.e0cd853103d6@nixpkgs.nixlore.dev>
In-Reply-To: <529663@nixpkgs.nixlore.dev>
References: <529663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529663/commits/e0cd853103d647720fd9049223052a434fb9cacd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bbed877995f721e7d7f76e959f88166073a7e41)
---
 .github/workflows/teams.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/teams.yml b/.github/workflows/teams.yml
index 75abc601086b..09657b8049db 100644
--- a/.github/workflows/teams.yml
+++ b/.github/workflows/teams.yml
@@ -2,7 +2,7 @@ name: Teams
 
 on:
   schedule:
-    # Every Tuesday at 19:42 (randomly chosen)
+    # Every Monday at 19:42 (randomly chosen)
     - cron: '42 19 * * 1'
   workflow_dispatch:
 
