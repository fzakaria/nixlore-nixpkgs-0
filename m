From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add standard-imghdr to ocrfeeder dependencies
Date: Fri, 16 Jan 2026 18:20:22 +0000
Message-ID: <480775.patch.ab20112d2436@nixpkgs.nixlore.dev>
In-Reply-To: <480775@nixpkgs.nixlore.dev>
References: <480775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480775/commits/ab20112d2436940ef221bddf8f1041530ca94e7f
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrfeeder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oc/ocrfeeder/package.nix b/pkgs/by-name/oc/ocrfeeder/package.nix
index 5dc36c45b4ca..3554e3867424 100644
--- a/pkgs/by-name/oc/ocrfeeder/package.nix
+++ b/pkgs/by-name/oc/ocrfeeder/package.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
         reportlab
         odfpy
         pygobject3
+        standard-imghdr
       ]
     ))
   ];
