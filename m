From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snippetpixie: 1.5.3 -> 1.5.4
Date: Sun, 29 Nov 2026 23:15:12 +0000
Message-ID: <595284.patch.7abc0d50e39c@nixpkgs.nixlore.dev>
In-Reply-To: <595284@nixpkgs.nixlore.dev>
References: <595284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595284/commits/7abc0d50e39cfffe4d747162bc877b8c44f3e623
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snippetpixie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snippetpixie/package.nix b/pkgs/by-name/sn/snippetpixie/package.nix
index 88a065f87975..adaf8077e80c 100644
--- a/pkgs/by-name/sn/snippetpixie/package.nix
+++ b/pkgs/by-name/sn/snippetpixie/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snippetpixie";
-  version = "1.5.3";
+  version = "1.5.4";
 
   src = fetchFromGitHub {
     owner = "ianmjones";
     repo = "snippetpixie";
     rev = finalAttrs.version;
-    sha256 = "0gs3d9hdywg4vcfbp4qfcagfjqalfgw9xpvywg4pw1cm3rzbdqmz";
+    sha256 = "sha256-4ZBqSBA4Jfh3OP0Ypf1Ebra6cB639IlxYOpDaz8gVuM=";
   };
 
   nativeBuildInputs = [
