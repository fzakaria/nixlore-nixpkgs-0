From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] php84: 8.4.11 -> 8.4.12
Date: Tue, 09 Sep 2025 12:18:37 +0000
Message-ID: <441448.patch.b791e737f4a8@nixpkgs.nixlore.dev>
In-Reply-To: <441448@nixpkgs.nixlore.dev>
References: <441448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441448/commits/b791e737f4a88ab10253f01f582f51e00d9857b8
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://www.php.net/ChangeLog-8.php#8.4.12
(cherry picked from commit 459de06328ab03b0e36241e1797dada3bb529e7a)
---
 pkgs/development/interpreters/php/8.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.4.nix b/pkgs/development/interpreters/php/8.4.nix
index 1591c2c5aad9..3f45bf634d80 100644
--- a/pkgs/development/interpreters/php/8.4.nix
+++ b/pkgs/development/interpreters/php/8.4.nix
@@ -4,8 +4,8 @@ let
   base = callPackage ./generic.nix (
     _args
     // {
-      version = "8.4.11";
-      hash = "sha256-LDnHW1TfibARlbcq0O4fzUkMcdsYvFK81h+y/7V7Jvo=";
+      version = "8.4.12";
+      hash = "sha256-Lr1TgusJDWAwh9pkntId5ksHlha8mgKrvFMribF+NGg=";
     }
   );
 in
