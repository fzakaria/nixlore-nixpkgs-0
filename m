From: "mfukuba" <12195032+mfukuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_4_0: 4.0.2 -> 4.0.3
Date: Tue, 21 Apr 2026 13:14:41 +0000
Message-ID: <512089.patch.5e41e0c46890@nixpkgs.nixlore.dev>
In-Reply-To: <512089@nixpkgs.nixlore.dev>
References: <512089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512089/commits/5e41e0c468903562cb53b1b7b3e62e29734b72f8
X-GitHub-Login: mfukuba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 6f90732dc92c..78fd663df99f 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -407,8 +407,8 @@ in
   };
 
   ruby_4_0 = generic {
-    version = rubyVersion "4" "0" "2" "";
-    hash = "sha256-UVArJrULaN9JYzNspB42jN6SySj6+RZU3kxMF5H4Kqw=";
+    version = rubyVersion "4" "0" "3" "";
+    hash = "sha256-d5ZKzDcNXIN1uVAuW6bBPAPvkaueufUhyE+0K5yaaw8=";
     cargoHash = "sha256-z7NwWc4TaR042hNx0xgRkh/BQEpEJtE53cfrN0qNiE0=";
   };
 
