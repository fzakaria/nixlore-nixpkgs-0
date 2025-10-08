From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_3_4: 3.4.6 -> 3.4.7
Date: Wed, 08 Oct 2025 22:19:35 +0000
Message-ID: <450091.patch.6132ff3ee5a9@nixpkgs.nixlore.dev>
In-Reply-To: <450091@nixpkgs.nixlore.dev>
References: <450091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450091/commits/6132ff3ee5a9509d0aeb66a01a7d662c6384289b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://www.ruby-lang.org/en/news/2025/10/07/ruby-3-4-7-released/
(cherry picked from commit abb38fde2b4d5f3c58fedd2f72c1d12c85b9f940)
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index d3caf2decfe1..30b0d3dc0351 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -432,8 +432,8 @@ in
   };
 
   ruby_3_4 = generic {
-    version = rubyVersion "3" "4" "6" "";
-    hash = "sha256-48Gauej0GzcjEk+8ARTN58v1XmWqnFjBKs2J7JwN0bk=";
+    version = rubyVersion "3" "4" "7" "";
+    hash = "sha256-I4FabQlWlveRkJD9w+L5RZssg9VyJLLkRs4fX3Mz7zY=";
     cargoHash = "sha256-5Tp8Kth0yO89/LIcU8K01z6DdZRr8MAA0DPKqDEjIt0=";
   };
 }
