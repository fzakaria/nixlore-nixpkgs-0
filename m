From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wsjtz: 2.0.16 -> 2.0.9
Date: Fri, 03 Jul 2026 12:48:03 +0000
Message-ID: <538113.patch.48c248edae33@nixpkgs.nixlore.dev>
In-Reply-To: <538113@nixpkgs.nixlore.dev>
References: <538113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538113/commits/48c248edae332613d08b746f137088884e1d6e17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsjtz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
index a18366c48128..70d1c6f633e0 100644
--- a/pkgs/by-name/ws/wsjtz/package.nix
+++ b/pkgs/by-name/ws/wsjtz/package.nix
@@ -7,13 +7,13 @@
 wsjtx.overrideAttrs (
   finalAttrs: old: {
     pname = "wsjtz";
-    version = "2.0.16";
+    version = "2.0.9";
 
     src = fetchFromGitHub {
       owner = "sq9fve";
       repo = "wsjt-z";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-O7HHAr3am4bH4b/RldoaB9LWWhciUbDc+u+lPO60UUY=";
+      hash = "sha256-3E8iyU8bNjiReYrLrN/8mlol3P5TJjmFplVVj4536Io=";
     };
 
     postInstall = ''
