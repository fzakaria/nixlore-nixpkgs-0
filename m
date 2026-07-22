From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] freebsd: main: 9ec8196f68ba -> 2b1df6149e8a
Date: Wed, 22 Jul 2026 19:56:25 +0000
Message-ID: <544665.patch.3e3bcc54a402@nixpkgs.nixlore.dev>
In-Reply-To: <544665@nixpkgs.nixlore.dev>
References: <544665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544665/commits/3e3bcc54a402a0cf91cfe0003c2373ac2a604552
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump to current FreeBSD main (16.0-CURRENT), pinned to the newest rev
the GitHub mirror can serve.

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/os-specific/bsd/freebsd/versions.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/versions.json b/pkgs/os-specific/bsd/freebsd/versions.json
index 0f80beabb7d4..bb2964f369b0 100644
--- a/pkgs/os-specific/bsd/freebsd/versions.json
+++ b/pkgs/os-specific/bsd/freebsd/versions.json
@@ -1,15 +1,15 @@
 {
   "main": {
-    "hash": "sha256-2bJSM8zOFzAFXhrWZX06ULA0p6MvdJZ3VEHI9Q+bU1g=",
+    "hash": "sha256-wNbrPhnoAXkfi/ClLCZ1RCc+JlPHpmeDxzpGJD1LQIU=",
     "ref": "main",
     "refType": "branch",
-    "rev": "9ec8196f68bac015965164f7f1a65c619bab4e85",
+    "rev": "2b1df6149e8a2d50a09d13c64d1574dad91e10b1",
     "supported": false,
     "version": {
       "branch": "CURRENT",
       "major": 16,
       "minor": 0,
-      "reldate": "1600004",
+      "reldate": "1600019",
       "release": "16.0-CURRENT",
       "revision": "16.0",
       "type": "FreeBSD",
