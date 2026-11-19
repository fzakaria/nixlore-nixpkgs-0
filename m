From: "mfukuba" <12195032+mfukuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_3_4: 3.4.12 -> 3.4.13
Date: Thu, 19 Nov 2026 08:24:29 +0000
Message-ID: <590275.patch.26117febb814@nixpkgs.nixlore.dev>
In-Reply-To: <590275@nixpkgs.nixlore.dev>
References: <590275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590275/commits/26117febb814659f1ec1eea9e5e39d6550bafb8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ruby/ruby/releases/tag/v3_4_13

Assisted-by: Codex (GPT-6.2 Sol)
(cherry picked from commit b41da7dd00b9a31982cb5e87c3766c0d9bc8d2b4)
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 573825763beb..0558b3dd1da8 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -405,8 +405,8 @@ in
   };
 
   ruby_3_4 = generic {
-    version = rubyVersion "3" "4" "12" "";
-    hash = "sha256-Xl2FrZOwrczLrUdzNoD0iSvQB44zQkN/e6vOAcGHJHk=";
+    version = rubyVersion "3" "4" "13" "";
+    hash = "sha256-0NO/PdjCJKPDt+zYFqDxssvPT4e1r8vb6R0/7xd/NRo=";
     cargoHash = "sha256-5Tp8Kth0yO89/LIcU8K01z6DdZRr8MAA0DPKqDEjIt0=";
   };
 
