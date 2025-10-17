From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] uclient: no longer broken on darwin
Date: Fri, 17 Oct 2025 17:25:35 +0000
Message-ID: <452993.patch.d1369ce9c153@nixpkgs.nixlore.dev>
In-Reply-To: <452993@nixpkgs.nixlore.dev>
References: <452993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452993/commits/d1369ce9c153cf656a112a42fa416484c234c56b
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uclient/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/uc/uclient/package.nix b/pkgs/by-name/uc/uclient/package.nix
index 186076019768..af69a84ab72e 100644
--- a/pkgs/by-name/uc/uclient/package.nix
+++ b/pkgs/by-name/uc/uclient/package.nix
@@ -42,6 +42,5 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ mkg20001 ];
     mainProgram = "uclient-fetch";
     platforms = platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
