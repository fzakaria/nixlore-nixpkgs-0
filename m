From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs-lib/formats: add figsoda as a code owner of json2x
Date: Sun, 26 Apr 2026 22:04:05 +0000
Message-ID: <513796.patch.c4c771718410@nixpkgs.nixlore.dev>
In-Reply-To: <513796@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796/commits/c4c771718410c1449becf7d62b9442bd2e0951a0
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stunkymonkey and h7x4 are also added to not override the owners of
/pkgs/pkgs-lib, see #517123
---
 ci/OWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 6e2ba2f601ae..2492a221a7c8 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -73,6 +73,7 @@
 
 ## Format generators/serializers
 /pkgs/pkgs-lib                                   @Stunkymonkey @h7x4
+/pkgs/pkgs-lib/formats/json2x                    @Stunkymonkey @h7x4 @figsoda
 
 # Nixpkgs build-support
 /pkgs/build-support/writers @lassulus
