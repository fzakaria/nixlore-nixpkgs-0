From: "mfukuba" <12195032+mfukuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_4_0: 4.0.9 -> 4.0.10
Date: Thu, 19 Nov 2026 11:52:36 +0000
Message-ID: <590399.patch.a27540aa2d6d@nixpkgs.nixlore.dev>
In-Reply-To: <590399@nixpkgs.nixlore.dev>
References: <590399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590399/commits/a27540aa2d6def7b65213b595200f1016ff9eeea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ruby/ruby/releases/tag/v4.0.10

Assisted-by: Codex (GPT-6.2 Sol)
(cherry picked from commit 3b123acf9ae23738f45abb9fd15a0ae68fe9eeec)
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 573825763beb..560727a45cc2 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -411,8 +411,8 @@ in
   };
 
   ruby_4_0 = generic {
-    version = rubyVersion "4" "0" "9" "";
-    hash = "sha256-w1NQaC/wULeXAtV63kUW5zNgY/UQFV0Z+y+1s/OQlRE=";
+    version = rubyVersion "4" "0" "10" "";
+    hash = "sha256-tT7vM3H6XT47dDQO3NAV8G1diFOWjU5TmlJk/OQe2fE=";
     cargoHash = "sha256-z7NwWc4TaR042hNx0xgRkh/BQEpEJtE53cfrN0qNiE0=";
   };
 
