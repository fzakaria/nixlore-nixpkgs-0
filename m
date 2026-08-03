From: "Ivan Berlin" <me@godmod.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-videobridge: 2.3-249-g9a2123ad4 -> 2.3-295-g8d5c0037b
Date: Mon, 03 Aug 2026 02:56:33 +0000
Message-ID: <548652.patch.0fdd3eccf5e1@nixpkgs.nixlore.dev>
In-Reply-To: <548652@nixpkgs.nixlore.dev>
References: <548652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548652/commits/0fdd3eccf5e12973094a41c528ba3e745289cbeb
X-GitHub-Login: g0dm0d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-videobridge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-videobridge/package.nix b/pkgs/by-name/ji/jitsi-videobridge/package.nix
index e40ef5360577..7183325eda68 100644
--- a/pkgs/by-name/ji/jitsi-videobridge/package.nix
+++ b/pkgs/by-name/ji/jitsi-videobridge/package.nix
@@ -11,10 +11,10 @@
 
 let
   pname = "jitsi-videobridge2";
-  version = "2.3-249-g9a2123ad4";
+  version = "2.3-295-g8d5c0037b";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jitsi-videobridge2_${version}-1_all.deb";
-    sha256 = "b8hYuDyweRLAagaehHMzC2/XjZHNlxMchM8za8zPtj4=";
+    sha256 = "+9h3hlPUlMO8+nTz6sA8MnDXo64cSI+mjK2aGwbWt9I=";
   };
 in
 stdenv.mkDerivation {
