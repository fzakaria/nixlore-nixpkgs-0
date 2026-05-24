From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/85] ci: add resource group
Date: Sun, 24 May 2026 16:41:29 +0000
Message-ID: <523674.patch.a4e57e569558@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/a4e57e569558e9b42eb9dede342a5e37b7e6e25e
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitlab-ci.yml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 42deb472a801..1e1943a0806a 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -10,6 +10,8 @@ build_x86_64-linux:
   artifacts:
     paths:
       - nixpkgs.tar.xz
+  environment: production_linux
+  resource_group: production_linux
 
 build_aarch64-darwin:
   timeout: 10h
@@ -25,3 +27,6 @@ build_aarch64-darwin:
   artifacts:
     paths:
       - nixpkgs.tar.xz
+  environment: production_mac
+  resource_group: production_mac
+
