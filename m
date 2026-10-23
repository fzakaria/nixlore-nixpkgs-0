From: "Robbe Van Petegem" <git@robbevp.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_3_4: 3.4.11 -> 3.4.12
Date: Fri, 23 Oct 2026 07:57:45 +0000
Message-ID: <577701.patch.e84c772f3d01@nixpkgs.nixlore.dev>
In-Reply-To: <577701@nixpkgs.nixlore.dev>
References: <577701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577701/commits/e84c772f3d0172ea49388a832dd102098b82ab19
X-GitHub-Login: robbevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ruby/ruby/releases/tag/v3_4_12
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 669e3104acee..41f63aadf453 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -399,8 +399,8 @@ in
   mkRuby = generic;
 
   ruby_3_4 = generic {
-    version = rubyVersion "3" "4" "11" "";
-    hash = "sha256-XCK+RFJDErPUM9aHObzFMGM7HaXvi6CvoKN2gNoX094=";
+    version = rubyVersion "3" "4" "12" "";
+    hash = "sha256-Xl2FrZOwrczLrUdzNoD0iSvQB44zQkN/e6vOAcGHJHk=";
     cargoHash = "sha256-5Tp8Kth0yO89/LIcU8K01z6DdZRr8MAA0DPKqDEjIt0=";
   };
 
