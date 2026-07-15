From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlay: fix version scheme
Date: Wed, 15 Jul 2026 22:00:02 +0000
Message-ID: <542382.patch.dc98d06fdeaf@nixpkgs.nixlore.dev>
In-Reply-To: <542382@nixpkgs.nixlore.dev>
References: <542382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542382/commits/dc98d06fdeaf1acdb88e9e72453d207dc710c960
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlay/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wlay/package.nix b/pkgs/by-name/wl/wlay/package.nix
index 183a7c5b814a..12c9ebc10668 100644
--- a/pkgs/by-name/wl/wlay/package.nix
+++ b/pkgs/by-name/wl/wlay/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation {
   pname = "wlay";
-  version = "unstable-2022-01-26";
+  version = "0-unstable-2022-01-26";
 
   src = fetchFromGitHub {
     owner = "atx";
