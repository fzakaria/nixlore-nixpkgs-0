From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] php85: 8.5.5 -> 8.5.6
Date: Tue, 19 May 2026 10:46:54 +0000
Message-ID: <521895.patch.361c5a575261@nixpkgs.nixlore.dev>
In-Reply-To: <521895@nixpkgs.nixlore.dev>
References: <521895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521895/commits/361c5a575261fad79abb7032280b6617c31f3c76
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef8d90aa92e67674c9eb4dba65a1b706d8ae9648)
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 2f33ad4c168d..1ba5fb6976fb 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -81,7 +81,7 @@ in
     hash = "sha256-ziXSYQpflSKsj1P7t7goC1wCGZHpvZE3BoycYp2f+1Y=";
   };
   php85 = mkPhp {
-    version = "8.5.5";
-    hash = "sha256-7iYr7/YcQxll0flxkoVLNiCK3qw4mDw0mLs1AK6HKDw=";
+    version = "8.5.6";
+    hash = "sha256-RFckD2XwxZpiCSDWbNqxsSEApDHgOtn+vjixOhsllX8=";
   };
 }
