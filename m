From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_3_3: 3.3.13 -> 3.3.14
Date: Thu, 19 Nov 2026 12:39:00 +0000
Message-ID: <590441.patch.84fa90f2f7d4@nixpkgs.nixlore.dev>
In-Reply-To: <590441@nixpkgs.nixlore.dev>
References: <590441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590441/commits/84fa90f2f7d4a95e6b6c0bd9ac4e4f3498979288
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 573825763beb..8cbbdefe3ff9 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -399,8 +399,8 @@ in
   mkRuby = generic;
 
   ruby_3_3 = generic {
-    version = rubyVersion "3" "3" "13" "";
-    hash = "sha256-TK5y6XG9HNsgyofSmRERgkF8UnbBYt6OrQqwUxQmzWE=";
+    version = rubyVersion "3" "3" "14" "";
+    hash = "sha256-0EOO4pGwysr5fHpx30yTnX8yZcjC0bj/4nMR9x/GgLA=";
     cargoHash = "sha256-xE7Cv+NVmOHOlXa/Mg72CTSaZRb72lOja98JBvxPvSs=";
   };
 
