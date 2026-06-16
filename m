From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kerbrute: fix installCheckPhase attribute
Date: Tue, 16 Jun 2026 19:46:21 +0000
Message-ID: <532436.patch.f05db2b79d33@nixpkgs.nixlore.dev>
In-Reply-To: <532436@nixpkgs.nixlore.dev>
References: <532436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532436/commits/f05db2b79d3336d4a12541d3fe142820953831b9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kerbrute/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/kerbrute/package.nix b/pkgs/by-name/ke/kerbrute/package.nix
index 25a814a0cfdb..9eaecfbbf20e 100644
--- a/pkgs/by-name/ke/kerbrute/package.nix
+++ b/pkgs/by-name/ke/kerbrute/package.nix
@@ -21,7 +21,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     impacket
   ];
 
-  installChechPhase = ''
+  installCheckPhase = ''
     $out/bin/kerbrute --version
   '';
 
