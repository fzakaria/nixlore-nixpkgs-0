From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylog-6_0: 6.0.8 -> 6.0.14
Date: Sun, 31 Aug 2025 21:30:33 +0000
Message-ID: <439009.patch.de397682a25f@nixpkgs.nixlore.dev>
In-Reply-To: <439009@nixpkgs.nixlore.dev>
References: <439009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439009/commits/de397682a25fd545ef99ab048e7ec450bb801ab3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a8f1e03d580ef26602ffe671c40fc67bff8ea83)
---
 pkgs/tools/misc/graylog/6.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/graylog/6.0.nix b/pkgs/tools/misc/graylog/6.0.nix
index 76850f5091a2..e7c1499c1167 100644
--- a/pkgs/tools/misc/graylog/6.0.nix
+++ b/pkgs/tools/misc/graylog/6.0.nix
@@ -3,8 +3,8 @@ let
   buildGraylog = callPackage ./graylog.nix { };
 in
 buildGraylog {
-  version = "6.0.8";
-  hash = "sha256-j+TkXoogRd24oo0grzDGGEOyQlf2+cMxY3nKCWamS6c=";
+  version = "6.0.14";
+  hash = "sha256-PH3xAO4bb5SvcqZoRoQeRaIBZdGfoRd3Kcnr603hYaI=";
   maintainers = with lib.maintainers; [ bbenno ];
   license = lib.licenses.sspl;
 }
