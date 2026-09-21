From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstrangle: fix invalid unstable version scheme
Date: Mon, 21 Sep 2026 15:05:36 +0000
Message-ID: <565576.patch.ee7df79edcb4@nixpkgs.nixlore.dev>
In-Reply-To: <565576@nixpkgs.nixlore.dev>
References: <565576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565576/commits/ee7df79edcb45d7561cbfc2943a5e586c285335f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/li/libstrangle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libstrangle/package.nix b/pkgs/by-name/li/libstrangle/package.nix
index 30f4ddeac2d1..0dde9f0d8f9a 100644
--- a/pkgs/by-name/li/libstrangle/package.nix
+++ b/pkgs/by-name/li/libstrangle/package.nix
@@ -9,7 +9,7 @@
 
 stdenv_32bit.mkDerivation {
   pname = "libstrangle";
-  version = "unstable-202202022";
+  version = "0.1.1-unstable-2022-02-22";
 
   buildInputs = [
     libGL
