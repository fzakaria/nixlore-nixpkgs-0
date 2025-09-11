From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/gr/grott/package.nix
Date: Thu, 11 Sep 2025 02:03:40 +0000
Message-ID: <441941.patch.5a25af257f29@nixpkgs.nixlore.dev>
In-Reply-To: <441941@nixpkgs.nixlore.dev>
References: <441941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441941/commits/5a25af257f297c309ee767b395c779cae1daffe7
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/by-name/gr/grott/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grott/package.nix b/pkgs/by-name/gr/grott/package.nix
index 7c026ac72ff9..e31379480e03 100644
--- a/pkgs/by-name/gr/grott/package.nix
+++ b/pkgs/by-name/gr/grott/package.nix
@@ -6,7 +6,7 @@
 }:
 let
   version = "2.8.3";
-  versionSuffix = "-master";
+  versionSuffix = "-unstable-2025-05-27";
 in
 python3Packages.buildPythonApplication {
   pname = "grott";
