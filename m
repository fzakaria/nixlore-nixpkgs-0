From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gosu: 1.19 -> 1.20
Date: Sun, 25 Oct 2026 14:23:27 +0000
Message-ID: <578817.patch.3bb542dd3382@nixpkgs.nixlore.dev>
In-Reply-To: <578817@nixpkgs.nixlore.dev>
References: <578817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578817/commits/3bb542dd3382b7b327db29fd9dcaabaad01ffb93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gosu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gosu/package.nix b/pkgs/by-name/go/gosu/package.nix
index a2c2a3ac27a6..af46a57b7ad5 100644
--- a/pkgs/by-name/go/gosu/package.nix
+++ b/pkgs/by-name/go/gosu/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gosu";
-  version = "1.19";
+  version = "1.20";
 
   src = fetchFromGitHub {
     owner = "tianon";
     repo = "gosu";
     rev = finalAttrs.version;
-    hash = "sha256-Kl7roHOoKVPhWX4TWXP65brxV+bVBOAyphmWVpAQ15E=";
+    hash = "sha256-uF7ZxW56NqFbTizXrttXT+l6yq+6ptSc1csYDNu1Gnw=";
   };
 
-  vendorHash = "sha256-/Q9h3uwnna9YDqNv8+2VOMaCbvsf9r7CvPrWwv5DvLE=";
+  vendorHash = "sha256-wu5xczAvRH3CqsE+1+0w4aoxrM5RYm/yZSeXilKH1Jc=";
 
   ldflags = [
     "-d"
