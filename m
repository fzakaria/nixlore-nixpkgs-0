From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] movim: bump browser targets
Date: Thu, 05 Nov 2026 04:50:14 +0000
Message-ID: <583465.patch.f7de297d0c52@nixpkgs.nixlore.dev>
In-Reply-To: <583465@nixpkgs.nixlore.dev>
References: <583465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583465/commits/f7de297d0c52c374247b3f505b15c95075b28fd5
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Movim has been taking on newer ECMAScript & Sailfish OS moved from Fx 91
→ 141.
---
 pkgs/by-name/mo/movim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
index 81e4cb6b6663..2294289fea47 100644
--- a/pkgs/by-name/mo/movim/package.nix
+++ b/pkgs/by-name/mo/movim/package.nix
@@ -21,11 +21,11 @@ let
   defaultMinifyOpts = {
     script = {
       enable = false;
-      target = "es2020";
+      target = "es2022";
     };
     style = {
       enable = false;
-      browserslist = "defaults, Firefox ESR, Firefox 91, last 20 Firefox major versions, last 20 Chrome major versions, last 3 Safari major versions, last 1 KaiOS version, and supports css-variables";
+      browserslist = "defaults, Firefox ESR, Firefox 141, last 20 Firefox major versions, last 20 Chrome major versions, last 3 Safari major versions, last 1 KaiOS version, and supports css-variables";
     };
     svg = {
       enable = false;
