From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivsc-firmware: fix version
Date: Wed, 09 Sep 2026 16:19:27 +0000
Message-ID: <561652.patch.f63a558f6e2f@nixpkgs.nixlore.dev>
In-Reply-To: <561652@nixpkgs.nixlore.dev>
References: <561652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561652/commits/f63a558f6e2f342dc76aa9b5dc54c8ca6ca7228e
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivsc-firmware/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/iv/ivsc-firmware/package.nix b/pkgs/by-name/iv/ivsc-firmware/package.nix
index ca7d59e69ea1..fa9f515ed2c8 100644
--- a/pkgs/by-name/iv/ivsc-firmware/package.nix
+++ b/pkgs/by-name/iv/ivsc-firmware/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "ivsc-firmware";
-  version = "unstable-2024-06-14";
+  version = "0-unstable-2024-06-14";
 
   src = fetchFromGitHub {
     owner = "intel";
