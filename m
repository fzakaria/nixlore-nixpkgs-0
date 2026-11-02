From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imapfilter: 2.8.5 -> 2.8.6
Date: Mon, 02 Nov 2026 00:37:59 +0000
Message-ID: <582030.patch.8eaadee8eb2c@nixpkgs.nixlore.dev>
In-Reply-To: <582030@nixpkgs.nixlore.dev>
References: <582030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582030/commits/8eaadee8eb2cdecc5c3ff677a1f11f3f22186045
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapfilter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imapfilter/package.nix b/pkgs/by-name/im/imapfilter/package.nix
index d06674779f4b..99f7550f330e 100644
--- a/pkgs/by-name/im/imapfilter/package.nix
+++ b/pkgs/by-name/im/imapfilter/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imapfilter";
-  version = "2.8.5";
+  version = "2.8.6";
 
   src = fetchFromGitHub {
     owner = "lefcha";
     repo = "imapfilter";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-EiYVkEyOrgX2WwWzFyQcuVheYZs1s3CGl01fMwtXBog=";
+    sha256 = "sha256-7dwfFZJekVReNZSqeS++G48RwXNyeQl5DkMimKtpF0w=";
   };
   makeFlags = [
     "SSLCAFILE=/etc/ssl/certs/ca-bundle.crt"
