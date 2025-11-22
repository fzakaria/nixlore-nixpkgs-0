From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] stdenv/darwin: drop unnecessary llvm-manpages override
Date: Sat, 22 Nov 2025 01:41:20 +0000
Message-ID: <463900.patch.0adefff506db@nixpkgs.nixlore.dev>
In-Reply-To: <463900@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900/commits/0adefff506db1205d8fa11c247822d046d18165d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 5a8b427c35c4..7669332bed83 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -467,7 +467,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                 '';
                 passthru.isFromBootstrapFiles = true;
               };
-              llvm-manpages = self.llvmPackages.libllvm;
               lld = self.stdenv.mkDerivation {
                 name = "bootstrap-stage0-lld";
                 buildCommand = "";
