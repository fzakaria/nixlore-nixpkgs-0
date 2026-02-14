From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CONTRIBUTING: Ofborg is not required to use merge bot
Date: Sat, 14 Feb 2026 21:05:32 +0000
Message-ID: <490506.patch.4f5227c3cd15@nixpkgs.nixlore.dev>
In-Reply-To: <490506@nixpkgs.nixlore.dev>
References: <490506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490506/commits/4f5227c3cd154525a0ccd7de1fe1fb697d5e03d0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 679e4a220bd7..9d2b42e194d2 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -332,8 +332,7 @@ The bot will verify the following conditions, refusing to merge otherwise:
 - the invoker should be among the package maintainers on the targeted branch;
 - the package should reside in `pkgs/by-name`.
 
-Further, nixpkgs-merge-bot will ensure all CI checks and the ofborg builds for Linux have successfully completed before merging the pull request.
-Should the checks still be underway, the bot will wait for them to finish before attempting the merge again.
+Required status checks prevent PRs that fail them ("PR / ..." jobs) from being merged. Ofborg is not required by the checks.
 
 For other pull requests, please see [I opened a PR, how do I get it merged?](#i-opened-a-pr-how-do-i-get-it-merged).
 
