From: "Philipp Conrad" <philipp8101@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqmi: add doc output
Date: Tue, 26 May 2026 15:37:56 +0000
Message-ID: <524487.patch.82e3787e2c69@nixpkgs.nixlore.dev>
In-Reply-To: <524487@nixpkgs.nixlore.dev>
References: <524487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524487/commits/82e3787e2c6984d347277349c37daa79270492cb
X-GitHub-Login: philipp8101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libqmi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
index d0bd6bb1d99d..41196e51aaf6 100644
--- a/pkgs/by-name/li/libqmi/package.nix
+++ b/pkgs/by-name/li/libqmi/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
     "dev"
+    "doc"
   ];
 
   src = fetchFromGitLab {
