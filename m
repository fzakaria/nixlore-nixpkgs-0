From: "Jacob Abel" <jacobabel@nullpo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/strings.nix: Fix cmakeOptionType argument order in docs
Date: Sat, 29 Nov 2025 01:21:02 +0000
Message-ID: <466123.patch.c137fe9433a2@nixpkgs.nixlore.dev>
In-Reply-To: <466123@nixpkgs.nixlore.dev>
References: <466123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466123/commits/c137fe9433a23d8b1f2a6ffa65e94e12a2e614dd
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguments were listed out of order in the documentation. Fixes that.

Signed-off-by: Jacob Abel <jacobabel@nullpo.dev>
---
 lib/strings.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 5d3183bcef06..ee78db2beafa 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -2088,15 +2088,15 @@ rec {
 
     # Inputs
 
-    `feature`
-    : The feature to be set
-
     `type`
     : The type of the feature to be set, as described in
       https://cmake.org/cmake/help/latest/command/set.html
       the possible values (case insensitive) are:
       BOOL FILEPATH PATH STRING INTERNAL LIST
 
+    `feature`
+    : The feature to be set
+
     `value`
     : The desired value
 
