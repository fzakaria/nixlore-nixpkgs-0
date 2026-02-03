From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] x16-emulator: disable nixpkgs-update
Date: Tue, 03 Feb 2026 23:44:20 +0000
Message-ID: <486757.patch.e74c5634ccda@nixpkgs.nixlore.dev>
In-Reply-To: <486757@nixpkgs.nixlore.dev>
References: <486757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486757/commits/e74c5634ccdacc23a24677f3e511c3f9f9eba06c
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x1/x16/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/x1/x16/package.nix b/pkgs/by-name/x1/x16/package.nix
index 27cc806728b0..b1114d51b5fe 100644
--- a/pkgs/by-name/x1/x16/package.nix
+++ b/pkgs/by-name/x1/x16/package.nix
@@ -12,6 +12,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "x16-emulator";
   version = "48";
+  # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "X16Community";
