From: "Si Yu How" <howseeu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4: unpin fmt
Date: Wed, 04 Mar 2026 23:54:39 +0000
Message-ID: <496726.patch.d0f7d8da4781@nixpkgs.nixlore.dev>
In-Reply-To: <496726@nixpkgs.nixlore.dev>
References: <496726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496726/commits/d0f7d8da47819dfbefd9d97f67e6c0ad27379ab7
X-GitHub-Login: howsiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transmission has been updated to use fmt-12.1.0.
https://github.com/transmission/transmission/releases/tag/4.1.0-beta.4
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d57ac640cf35..de70e6f68661 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10719,7 +10719,6 @@ with pkgs;
   trustedqsl = tqsl; # Alias added 2019-02-10
 
   transmission_4 = callPackage ../applications/networking/p2p/transmission/4.nix {
-    fmt = fmt_9;
     libutp = libutp_3_4;
   };
   libtransmission_4 = transmission_4.override {
