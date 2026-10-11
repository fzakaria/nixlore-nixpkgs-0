From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetty: 12.1.13 -> 12.1.14
Date: Sun, 11 Oct 2026 02:00:24 +0000
Message-ID: <572658.patch.e84af6ef53cb@nixpkgs.nixlore.dev>
In-Reply-To: <572658@nixpkgs.nixlore.dev>
References: <572658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572658/commits/e84af6ef53cbc73d8e4cc9c756f759b567b8303b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetty/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jetty/default.nix b/pkgs/by-name/je/jetty/default.nix
index 3b215c216d24..af09fbe20181 100644
--- a/pkgs/by-name/je/jetty/default.nix
+++ b/pkgs/by-name/je/jetty/default.nix
@@ -52,7 +52,7 @@ let
 in
 {
   jetty_12 = generic {
-    version = "12.1.13";
-    hash = "sha256-FBeQSRGNSStrkfUtDw19JvJq90esje/npB/dChu6t3U=";
+    version = "12.1.14";
+    hash = "sha256-8mm3uYaRpIZH5UylvOnRBCwOtfEqCIeHmXT0GPcLqiM=";
   };
 }
