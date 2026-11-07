From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srt: 1.5.6 -> 1.5.7
Date: Sat, 07 Nov 2026 20:29:17 +0000
Message-ID: <556761.c6712628827@nixpkgs.nixlore.dev>
In-Reply-To: <556761@nixpkgs.nixlore.dev>
References: <556761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556761#issuecomment-6712628827
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changed the `v1.5.7` tag since @r-ryantm made this PR (moving it forward by 1 commit); looks like they fixed their missing `CMakeLists.txt` version bump:
```diff
899348d8318eb9a3c5a5b6ec43c4a1114288773a
  author: cl-ment <cl-ment@users.noreply.github.com> 2026-08-28T08:51:08+02:00
  committer: GitHub 2026-08-28T08:51:08+02:00
  Change to version 1.5.7
parent: d99d2e1a3b1a213b03c7dfbea5133898935fdeea
 CMakeLists.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
diff --git a/CMakeLists.txt b/CMakeLists.txt
index e10715a..4933de2 100755
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -8,7 +8,7 @@
 #
 
 cmake_minimum_required (VERSION 3.5 FATAL_ERROR)
-set (SRT_VERSION 1.5.6)
+set (SRT_VERSION 1.5.7)
 
 set (CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/scripts")
 include(CheckSymbolExists)
```
I will push an update of the hash here, and also resolve the merge conflict.
