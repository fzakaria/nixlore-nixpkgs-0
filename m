From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] roborev: 0.39.0 -> 0.46.1
Date: Mon, 02 Mar 2026 15:36:08 +0000
Message-ID: <495870.patch.cd0e7b9c58d6@nixpkgs.nixlore.dev>
In-Reply-To: <495870@nixpkgs.nixlore.dev>
References: <495870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495870/commits/cd0e7b9c58d659b4fa97ea30fb1628effbc9c900
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/ro/roborev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/roborev/package.nix b/pkgs/by-name/ro/roborev/package.nix
index bfc08950b36b..024269cecc6e 100644
--- a/pkgs/by-name/ro/roborev/package.nix
+++ b/pkgs/by-name/ro/roborev/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "roborev";
-  version = "0.39.0";
+  version = "0.46.1";
 
   src = fetchFromGitHub {
     owner = "roborev-dev";
     repo = "roborev";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oxiJwGxiEkxJH2Ao6aHXwYuqerZii26sIYydLfCZA6g=";
+    hash = "sha256-E5AcXd63sNRoRc8SCVlV5Jv5arjgpCR/8knZHJ8UG0k=";
   };
 
-  vendorHash = "sha256-9jLxJ4iKuuAAxF8eNbRCoTMv+WmQjGIOl3PC0HZOi6M=";
+  vendorHash = "sha256-chHhETsoDGJEw1CijPmKEVUIc5dhwGytFBFCWuO5GRY=";
 
   subPackages = [ "cmd/roborev" ];
 
