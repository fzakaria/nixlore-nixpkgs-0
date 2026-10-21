From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transcribe: 9.70.1 -> 9.70.3
Date: Wed, 21 Oct 2026 15:04:21 +0000
Message-ID: <576884.patch.a862f2e54728@nixpkgs.nixlore.dev>
In-Reply-To: <576884@nixpkgs.nixlore.dev>
References: <576884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576884/commits/a862f2e54728262ec093cc3ab74f4d9c55612cf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transcribe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/transcribe/package.nix b/pkgs/by-name/tr/transcribe/package.nix
index db949e49aabe..5ce9371f4b49 100644
--- a/pkgs/by-name/tr/transcribe/package.nix
+++ b/pkgs/by-name/tr/transcribe/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation rec {
   pname = "transcribe";
-  version = "9.70.1";
+  version = "9.70.3";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchzip {
         url = "https://www.seventhstring.com/xscribe/downlo/xscsetup-${version}.tar.gz";
-        sha256 = "sha256-rWYAXz+ysf7y3Dz2lUv+o8h78rHTCCFsBUexv1mRwEQ=";
+        sha256 = "sha256-cQ57anI41314cxdziV+9TLVfMsicD7KRn7yrJyyvQ6A=";
       }
     else
       throw "Platform not supported";
