From: "Joel Baranick" <jbaranick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bats: 1.12.0 -> 1.13.0
Date: Wed, 04 Feb 2026 23:35:24 +0000
Message-ID: <487076.patch.f87bb6a1a70b@nixpkgs.nixlore.dev>
In-Reply-To: <487076@nixpkgs.nixlore.dev>
References: <487076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487076/commits/f87bb6a1a70b011d50df879622634db0f875c398
X-GitHub-Login: kadaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bats/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
index 5396fb6ffa22..7d79d085569d 100644
--- a/pkgs/by-name/ba/bats/package.nix
+++ b/pkgs/by-name/ba/bats/package.nix
@@ -28,7 +28,7 @@
 
 resholve.mkDerivation rec {
   pname = "bats";
-  version = "1.12.0";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "bats-core";
