From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerrit_3_14: 3.14.4 -> 3.14.5
Date: Thu, 05 Nov 2026 02:14:04 +0000
Message-ID: <583430.patch.9bea79ac1082@nixpkgs.nixlore.dev>
In-Reply-To: <583430@nixpkgs.nixlore.dev>
References: <583430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583430/commits/9bea79ac10828923907c0689873df9136b86d659
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.gerritcodereview.com/3.14.html#3145

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/3_14.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/3_14.nix b/pkgs/by-name/ge/gerrit/3_14.nix
index 9e7df0c8136f..1999f1cb9c3e 100644
--- a/pkgs/by-name/ge/gerrit/3_14.nix
+++ b/pkgs/by-name/ge/gerrit/3_14.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 
 callPackage ./generic.nix {
-  version = "3.14.4";
-  hash = "sha256-+sAGXBQlkEFKMe4Tf0yfZo5Sdm1MEUxOtXA3rfSNRqc=";
+  version = "3.14.5";
+  hash = "sha256-MR+iSyEmpsPvDfZmnKy6niOxW4g0aOrCQuiXLSPugxY=";
 }
