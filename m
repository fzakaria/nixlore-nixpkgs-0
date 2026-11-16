From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imapfilter: 2.8.6 -> 2.8.7
Date: Mon, 16 Nov 2026 12:48:14 +0000
Message-ID: <588997.patch.b0061cfc3049@nixpkgs.nixlore.dev>
In-Reply-To: <588997@nixpkgs.nixlore.dev>
References: <588997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588997/commits/b0061cfc304980fe61c2757eaed791265f39f708
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapfilter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imapfilter/package.nix b/pkgs/by-name/im/imapfilter/package.nix
index 99f7550f330e..0d6a10e789a7 100644
--- a/pkgs/by-name/im/imapfilter/package.nix
+++ b/pkgs/by-name/im/imapfilter/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imapfilter";
-  version = "2.8.6";
+  version = "2.8.7";
 
   src = fetchFromGitHub {
     owner = "lefcha";
     repo = "imapfilter";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-7dwfFZJekVReNZSqeS++G48RwXNyeQl5DkMimKtpF0w=";
+    sha256 = "sha256-NVF5gW5Z5/nflAIfNHtSwiNjS3PgiEgtkcZA5D6RpNQ=";
   };
   makeFlags = [
     "SSLCAFILE=/etc/ssl/certs/ca-bundle.crt"
