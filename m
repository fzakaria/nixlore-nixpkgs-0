From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mastodon: switch to ruby_3_4
Date: Sat, 17 Oct 2026 22:28:05 +0000
Message-ID: <575425.patch.61cc69b3981f@nixpkgs.nixlore.dev>
In-Reply-To: <575425@nixpkgs.nixlore.dev>
References: <575425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575425/commits/61cc69b3981f96effeaec11d1e7eca2aea27343a
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mastodon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/package.nix b/pkgs/by-name/ma/mastodon/package.nix
index 00b2e6c80870..8d363f797613 100644
--- a/pkgs/by-name/ma/mastodon/package.nix
+++ b/pkgs/by-name/ma/mastodon/package.nix
@@ -6,7 +6,7 @@
   nixosTests,
   yarn-berry_4,
   callPackage,
-  ruby_3_3,
+  ruby_3_4,
   writeShellScript,
   brotli,
   python3,
@@ -23,7 +23,7 @@
 }:
 let
   nodejs-slim = nodejs-slim_22;
-  ruby = ruby_3_3;
+  ruby = ruby_3_4;
   yarn-berry = yarn-berry_4.override { nodejs = nodejs-slim; };
 in
 
