From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sftpgo: 2.7.6 -> 2.8.0
Date: Wed, 09 Dec 2026 00:10:00 +0000
Message-ID: <599643.patch.79669b95b9ab@nixpkgs.nixlore.dev>
In-Reply-To: <599643@nixpkgs.nixlore.dev>
References: <599643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599643/commits/79669b95b9ab993dce34d555eb97e719c2dd9ea1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sftpgo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sf/sftpgo/package.nix b/pkgs/by-name/sf/sftpgo/package.nix
index 057504699c9a..9a815d824018 100644
--- a/pkgs/by-name/sf/sftpgo/package.nix
+++ b/pkgs/by-name/sf/sftpgo/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "sftpgo";
-  version = "2.7.6";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "drakkan";
     repo = "sftpgo";
     tag = "v${version}";
-    hash = "sha256-BuCKn6Y0ORBKPYPqf8gCOr9/i+f2wv0/SnnumP6XpBs=";
+    hash = "sha256-L8cX+h3dNIYV+XI2Pr6rvM/pU/TYHQOaPVSFIhT8LMg=";
   };
 
-  vendorHash = "sha256-iIpYKuHkLB7wzpTIgz9W2L7bnVHvs21ich8omsc0J+c=";
+  vendorHash = "sha256-OO7f4Hkrp1A0GcslGhe52/ebvCQHBgqU6TQK98KBAlk=";
 
   ldflags = [
     "-s"
