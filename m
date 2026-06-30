From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-support/lib/meson: add Xtensa
Date: Tue, 30 Jun 2026 19:23:18 +0000
Message-ID: <537158.patch.a70393b2942e@nixpkgs.nixlore.dev>
In-Reply-To: <537158@nixpkgs.nixlore.dev>
References: <537158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537158/commits/a70393b2942e145e868c09e145195a6ac12b1501
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/lib/meson.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/lib/meson.nix b/pkgs/build-support/lib/meson.nix
index 8d6bde448916..0545158b05e3 100644
--- a/pkgs/build-support/lib/meson.nix
+++ b/pkgs/build-support/lib/meson.nix
@@ -17,6 +17,8 @@ let
       "ppc64"
     else if isPower then
       "ppc"
+    else if isXtensa then
+      "xtensa"
     else
       platform.uname.processor;
 
