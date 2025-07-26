From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroic: don't depend on EOL libsoup
Date: Sat, 26 Jul 2025 05:07:14 +0000
Message-ID: <428513.patch.5762230543fd@nixpkgs.nixlore.dev>
In-Reply-To: <428513@nixpkgs.nixlore.dev>
References: <428513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428513/commits/5762230543fddfb46539c16194c832792c5a6dab
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entire dependency list needs a serious audit, but that's
a later problem (or we can just yeet them all and rely on UMU).
---
 pkgs/by-name/he/heroic/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/he/heroic/package.nix b/pkgs/by-name/he/heroic/package.nix
index d8218c4a94ae..d9410e5d606f 100644
--- a/pkgs/by-name/he/heroic/package.nix
+++ b/pkgs/by-name/he/heroic/package.nix
@@ -114,7 +114,6 @@ buildFHSEnv {
       libpulseaudio
       libselinux
       libsndfile
-      libsoup_2_4
       libtheora
       libtiff
       libunwind
