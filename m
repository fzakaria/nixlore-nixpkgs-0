From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flclash: add startupWMClass for desktop file
Date: Sat, 04 Jul 2026 04:17:20 +0000
Message-ID: <538301.patch.49201ac9f52a@nixpkgs.nixlore.dev>
In-Reply-To: <538301@nixpkgs.nixlore.dev>
References: <538301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538301/commits/49201ac9f52ac7c02c28a197f6ecccc4a5806a2c
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flclash/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
index eb941222e743..5efb29de1a11 100644
--- a/pkgs/by-name/fl/flclash/package.nix
+++ b/pkgs/by-name/fl/flclash/package.nix
@@ -83,6 +83,7 @@ flutter335.buildFlutterApplication {
       genericName = "FlClash";
       desktopName = "FlClash";
       categories = [ "Network" ];
+      startupWMClass = "com.follow.clash";
       keywords = [
         "FlClash"
         "Clash"
