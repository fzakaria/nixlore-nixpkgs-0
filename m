From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtail: enable `__structuredAttrs`
Date: Mon, 03 Aug 2026 02:27:33 +0000
Message-ID: <548645.patch.600b3d20397f@nixpkgs.nixlore.dev>
In-Reply-To: <548645@nixpkgs.nixlore.dev>
References: <548645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548645/commits/600b3d20397f7a0b32e3c4cd49080b0e93c255d3
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtail/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mt/mtail/package.nix b/pkgs/by-name/mt/mtail/package.nix
index aa47f549cb5c..708f39c7333d 100644
--- a/pkgs/by-name/mt/mtail/package.nix
+++ b/pkgs/by-name/mt/mtail/package.nix
@@ -9,6 +9,7 @@
 buildGoModule (finalAttrs: {
   pname = "mtail";
   version = "3.4.6";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jaqx0r";
