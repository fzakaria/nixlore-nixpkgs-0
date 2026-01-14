From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: 4.0.0 -> 4.0.1
Date: Wed, 14 Jan 2026 09:24:45 +0000
Message-ID: <479980.patch.3d81e14ed884@nixpkgs.nixlore.dev>
In-Reply-To: <479980@nixpkgs.nixlore.dev>
References: <479980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479980/commits/3d81e14ed8844c414b40f17391e8f955732279b6
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.ruby-lang.org/en/news/2026/01/13/ruby-4-0-1-released/
https://github.com/ruby/ruby/releases/tag/v4.0.1
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index b7e0338b2d07..50ed6bb2d5c0 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -406,8 +406,8 @@ in
   };
 
   ruby_4_0 = generic {
-    version = rubyVersion "4" "0" "0" "";
-    hash = "sha256-LoOJyMByy2WMk6E3JzLZ6shAgsiLBldQ2x5SpaxjAnE=";
+    version = rubyVersion "4" "0" "1" "";
+    hash = "sha256-OSS+LQXbMPTjX4Wb8Ci+hfS33QFxQUL9gj5K9d4vr50=";
     cargoHash = "sha256-z7NwWc4TaR042hNx0xgRkh/BQEpEJtE53cfrN0qNiE0=";
   };
 
