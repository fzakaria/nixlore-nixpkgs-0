From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] longview: use JSON::PP from perl
Date: Sun, 06 Dec 2026 20:11:27 +0000
Message-ID: <598439.patch.2899545f157f@nixpkgs.nixlore.dev>
In-Reply-To: <598439@nixpkgs.nixlore.dev>
References: <598439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598439/commits/2899545f157f2b475e9f923bc73f34cdc4cfe57e
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/longview/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/lo/longview/package.nix b/pkgs/by-name/lo/longview/package.nix
index fb066b7bfb41..808580040229 100644
--- a/pkgs/by-name/lo/longview/package.nix
+++ b/pkgs/by-name/lo/longview/package.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     CryptSSLeay
     IOSocketINET6
     LinuxDistribution
-    JSONPP
     JSON
     LogLogLite
     TryTiny
