From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlab: fix update.py
Date: Fri, 24 Apr 2026 08:38:29 +0000
Message-ID: <513022.patch.47203643b87c@nixpkgs.nixlore.dev>
In-Reply-To: <513022@nixpkgs.nixlore.dev>
References: <513022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513022/commits/47203643b87ca7240d98cf54104d9872052a9ce1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90b5fe45d8cf3cf59ae57ebee8c27bcf2a98af72)
---
 pkgs/by-name/gi/gitlab/update.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/gitlab/update.py b/pkgs/by-name/gi/gitlab/update.py
index dadd442ce871..042cd13f4c34 100755
--- a/pkgs/by-name/gi/gitlab/update.py
+++ b/pkgs/by-name/gi/gitlab/update.py
@@ -454,6 +454,7 @@ def commit_gitlab(old_version: str, new_version: str, new_rev: str) -> None:
             "pkgs/by-name/gi/gitlab-elasticsearch-indexer",
             "pkgs/by-name/gi/gitlab-kas",
             "pkgs/by-name/gi/gitlab-pages",
+            "pkgs/by-name/gi/gitlab-shell",
         ],
         cwd=NIXPKGS_PATH,
     )
