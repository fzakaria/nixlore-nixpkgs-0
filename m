From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler-no-sync: add backport label to action changes
Date: Fri, 22 Aug 2025 16:50:39 +0000
Message-ID: <435926.patch.f5267c408d92@nixpkgs.nixlore.dev>
In-Reply-To: <435926@nixpkgs.nixlore.dev>
References: <435926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435926/commits/f5267c408d9205aaaeec6e60e18d9230efb62f72
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes *only* the action is changed as well.
---
 .github/labeler-no-sync.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 850b11837ef0..65d54e81a0b2 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -26,6 +26,7 @@
   - any:
       - changed-files:
           - any-glob-to-any-file:
+              - .github/actions/*
               - .github/workflows/*
               - ci/**/*.*
 
