From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: use Python 3.13
Date: Thu, 26 Mar 2026 19:53:46 +0000
Message-ID: <503835.patch.bd6accf313f6@nixpkgs.nixlore.dev>
In-Reply-To: <503835@nixpkgs.nixlore.dev>
References: <503835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503835/commits/bd6accf313f6776632405eea2763979d502ba8f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mastodon/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/package.nix b/pkgs/by-name/ma/mastodon/package.nix
index b6bdd426d2ea..2bf76f28a662 100644
--- a/pkgs/by-name/ma/mastodon/package.nix
+++ b/pkgs/by-name/ma/mastodon/package.nix
@@ -9,7 +9,7 @@
   ruby_3_3,
   writeShellScript,
   brotli,
-  python311,
+  python3,
 
   # Allow building a fork or custom version of Mastodon:
   pname ? "mastodon",
@@ -23,7 +23,6 @@
 }:
 let
   nodejs-slim = nodejs-slim_22;
-  python3 = python311;
   ruby = ruby_3_3;
   yarn-berry = yarn-berry_4.override { nodejs = nodejs-slim; };
 in
