From: "ben" <ich@abwesend.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: ruby 3.4 -> 4.0
Date: Thu, 19 Nov 2026 14:21:39 +0000
Message-ID: <590479.patch.40645eaabcc6@nixpkgs.nixlore.dev>
In-Reply-To: <590479@nixpkgs.nixlore.dev>
References: <590479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590479/commits/40645eaabcc61ffe6d15ef853a67e6fe8f49068b
X-GitHub-Login: beanieboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mastodon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/package.nix b/pkgs/by-name/ma/mastodon/package.nix
index ba815c9991bd..c5f273d25b66 100644
--- a/pkgs/by-name/ma/mastodon/package.nix
+++ b/pkgs/by-name/ma/mastodon/package.nix
@@ -6,7 +6,7 @@
   nixosTests,
   yarn-berry_4,
   callPackage,
-  ruby_3_4,
+  ruby_4_0,
   writeShellScript,
   brotli,
   python3,
@@ -23,7 +23,7 @@
 }:
 let
   nodejs-slim = nodejs-slim_24;
-  ruby = ruby_3_4;
+  ruby = ruby_4_0;
   yarn-berry = yarn-berry_4.override { nodejs = nodejs-slim; };
 in
 
