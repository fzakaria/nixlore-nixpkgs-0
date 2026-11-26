From: "Robin Rittsteiger" <robinrittsteiger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] versitygw: retain existing package maintainers
Date: Thu, 26 Nov 2026 21:54:03 +0000
Message-ID: <593874.patch.c49924a39e7b@nixpkgs.nixlore.dev>
In-Reply-To: <593874@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874/commits/c49924a39e7b06b81049734d3656f2fee5312617
X-GitHub-Login: rrittste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versitygw/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
index 0899c6a4e7e0..5078a7092e80 100644
--- a/pkgs/by-name/ve/versitygw/package.nix
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -101,7 +101,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       adamcstephens
       genga898
-      rrittste
     ];
     mainProgram = "versitygw";
   };
