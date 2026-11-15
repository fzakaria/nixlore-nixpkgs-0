From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetty: 12.1.14 -> 12.1.16
Date: Sun, 15 Nov 2026 16:23:33 +0000
Message-ID: <588654.patch.9926ff2e53f3@nixpkgs.nixlore.dev>
In-Reply-To: <588654@nixpkgs.nixlore.dev>
References: <588654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588654/commits/9926ff2e53f35bc9b4b32105c083db84d1cb4cf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetty/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jetty/default.nix b/pkgs/by-name/je/jetty/default.nix
index af09fbe20181..206f1f17a490 100644
--- a/pkgs/by-name/je/jetty/default.nix
+++ b/pkgs/by-name/je/jetty/default.nix
@@ -52,7 +52,7 @@ let
 in
 {
   jetty_12 = generic {
-    version = "12.1.14";
-    hash = "sha256-8mm3uYaRpIZH5UylvOnRBCwOtfEqCIeHmXT0GPcLqiM=";
+    version = "12.1.16";
+    hash = "sha256-5F2S8/3mnp8ElkHF0mhKeAv9vH9ngoArQl0SwaPhYDc=";
   };
 }
