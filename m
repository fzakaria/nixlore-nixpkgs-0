From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/85] ci: fix unused artifact in build_mac
Date: Sun, 24 May 2026 16:40:44 +0000
Message-ID: <523674.patch.5e867de5ae25@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/5e867de5ae25bdeabada6387db406f11498db2d9
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitlab-ci.yml | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index a1919dea6f43..1af0030fbdaf 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -19,7 +19,4 @@ build_mac:
     - bash xzar-install.sh
     - bash xzar.sh
   stage: build
-  artifacts:
-    paths:
-      - nixpkgs.tar.xz
 
