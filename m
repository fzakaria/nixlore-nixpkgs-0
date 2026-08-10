From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .github/dependabot.yml: run on .github/actions/*/* too
Date: Mon, 10 Aug 2026 23:18:47 +0000
Message-ID: <551299.patch.749a05e998e5@nixpkgs.nixlore.dev>
In-Reply-To: <551299@nixpkgs.nixlore.dev>
References: <551299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551299/commits/749a05e998e54aad7fa08d94399ead3a06ffa3dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
(cherry picked from commit d09d53e1c55220f4c066dad5e2c5f9f6d8136781)
---
 .github/dependabot.yml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/.github/dependabot.yml b/.github/dependabot.yml
index 4dbbecef0c3b..94c89e03b699 100644
--- a/.github/dependabot.yml
+++ b/.github/dependabot.yml
@@ -1,7 +1,9 @@
 version: 2
 updates:
   - package-ecosystem: "github-actions"
-    directory: "/"
+    directories:
+      - "/"
+      - ".github/actions/*/*"
     schedule:
       interval: "weekly"
     labels: []
