From: "Robbe Van Petegem" <git@robbevp.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_4_0: 4.0.7 -> 4.0.9
Date: Thu, 22 Oct 2026 08:42:46 +0000
Message-ID: <577241.patch.13e9a147e7b7@nixpkgs.nixlore.dev>
In-Reply-To: <577241@nixpkgs.nixlore.dev>
References: <577241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577241/commits/13e9a147e7b7999cdfedc031db4d9cabd41f3e5b
X-GitHub-Login: robbevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ruby/ruby/releases/tag/v4.0.8
https://github.com/ruby/ruby/releases/tag/v4.0.9
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 669e3104acee..e359b4c6fae9 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -405,8 +405,8 @@ in
   };
 
   ruby_4_0 = generic {
-    version = rubyVersion "4" "0" "7" "";
-    hash = "sha256-kRrOIPkNBoyg5N2m0OTw+B5S5S8t1PQATHIeJTQS6C0=";
+    version = rubyVersion "4" "0" "9" "";
+    hash = "sha256-w1NQaC/wULeXAtV63kUW5zNgY/UQFV0Z+y+1s/OQlRE=";
     cargoHash = "sha256-z7NwWc4TaR042hNx0xgRkh/BQEpEJtE53cfrN0qNiE0=";
   };
 
