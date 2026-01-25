From: "rszyma" <rszyma.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airshipper: fix crash due to missing libasound2.so
Date: Sun, 25 Jan 2026 14:55:38 +0000
Message-ID: <483660.patch.568f592f9dad@nixpkgs.nixlore.dev>
In-Reply-To: <483660@nixpkgs.nixlore.dev>
References: <483660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483660/commits/568f592f9dad9bae4b51a88e242198501d7a272b
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airshipper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index 73f838a1f1e4..3ee52ec66abc 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -109,6 +109,7 @@ rustPlatform.buildRustPackage {
         libXrandr
         libXi
         libXcursor
+        alsa-lib
       ];
     in
     ''
