From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/93] cargo-llvm-cov: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:34 +0000
Message-ID: <516961.patch.e4add1595609@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/e4add159560995a74afdfddb9b38023f39b46628
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-llvm-cov/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-llvm-cov/package.nix b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
index 853476334d0d..b574be854bf4 100644
--- a/pkgs/by-name/ca/cargo-llvm-cov/package.nix
+++ b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
@@ -28,7 +28,7 @@ let
   version = "0.8.5";
 
   owner = "taiki-e";
-  homepage = "https://github.com/${owner}/${pname}";
+  homepage = "https://github.com/${owner}/cargo-llvm-cov";
 
   inherit (llvmPackages_19) llvm;
 in
