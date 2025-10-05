From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] minimal-bootstrap.heirloom: Remove unneeded stubs
Date: Sun, 05 Oct 2025 00:56:02 +0000
Message-ID: <448701.patch.a0685d704c3a@nixpkgs.nixlore.dev>
In-Reply-To: <448701@nixpkgs.nixlore.dev>
References: <448701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448701/commits/a0685d704c3a20dac47c15d7725cb24b9805bced
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These caused the build to fail, so they had to be removed.
---
 .../os-specific/linux/minimal-bootstrap/heirloom/stubs.h | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/heirloom/stubs.h b/pkgs/os-specific/linux/minimal-bootstrap/heirloom/stubs.h
index 5aef8168180b..002855eaa079 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/heirloom/stubs.h
+++ b/pkgs/os-specific/linux/minimal-bootstrap/heirloom/stubs.h
@@ -28,15 +28,6 @@ int mkstemp(char *t)
   return fd;
 }
 
-int putenv(char *string)
-{
-  return 0;
-}
-
-char* realpath (char* path, char* resolved) {
-  return NULL;
-}
-
 #define strncasecmp(a,b,n) strncmp(strupr(a),strupr(b),n)
 
 
