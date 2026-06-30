From: "mfukuba" <12195032+mfukuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_3_4: 3.4.9 -> 3.4.10
Date: Tue, 30 Jun 2026 13:25:09 +0000
Message-ID: <537061.patch.ccb4000a1697@nixpkgs.nixlore.dev>
In-Reply-To: <537061@nixpkgs.nixlore.dev>
References: <537061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537061/commits/ccb4000a169711bf3e3703dc672cc87d0586f3d4
X-GitHub-Login: mfukuba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/ruby/ruby/releases/tag/v3_4_10
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index e6eae5b7f7d2..3f84133b89a9 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -405,8 +405,8 @@ in
   };
 
   ruby_3_4 = generic {
-    version = rubyVersion "3" "4" "9" "";
-    hash = "sha256-e7TU9egHzCclHRTZ1ghtGCxbJYdRkeRKsVtwnNen3Zw=";
+    version = rubyVersion "3" "4" "10" "";
+    hash = "sha256-7O4tByoU8tFDR91W39j+XDEwq/URe/qsvaD075zEKew=";
     cargoHash = "sha256-5Tp8Kth0yO89/LIcU8K01z6DdZRr8MAA0DPKqDEjIt0=";
   };
 
