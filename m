From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab: adjust path to gitlab-workhorse in update.py
Date: Tue, 09 Jun 2026 20:02:21 +0000
Message-ID: <530062.patch.4b9dd6a4dfd3@nixpkgs.nixlore.dev>
In-Reply-To: <530062@nixpkgs.nixlore.dev>
References: <530062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530062/commits/4b9dd6a4dfd378359cdf36c333ed4a05f506b18b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It got moved to `pkgs/by-name/gitlab-workhorse`.
---
 pkgs/by-name/gi/gitlab/update.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/gitlab/update.py b/pkgs/by-name/gi/gitlab/update.py
index 042cd13f4c34..6a8fa4b70da8 100755
--- a/pkgs/by-name/gi/gitlab/update.py
+++ b/pkgs/by-name/gi/gitlab/update.py
@@ -455,6 +455,7 @@ def commit_gitlab(old_version: str, new_version: str, new_rev: str) -> None:
             "pkgs/by-name/gi/gitlab-kas",
             "pkgs/by-name/gi/gitlab-pages",
             "pkgs/by-name/gi/gitlab-shell",
+            "pkgs/by-name/gi/gitlab-workhorse",
         ],
         cwd=NIXPKGS_PATH,
     )
