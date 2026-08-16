From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmpp-dns: 0.6.3 -> 0.6.4
Date: Sun, 16 Aug 2026 09:52:49 +0000
Message-ID: <553270.patch.784dd1ef3242@nixpkgs.nixlore.dev>
In-Reply-To: <553270@nixpkgs.nixlore.dev>
References: <553270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553270/commits/784dd1ef3242f359cb4e10137ec411fae53a2ce9
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmpp-dns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xm/xmpp-dns/package.nix b/pkgs/by-name/xm/xmpp-dns/package.nix
index 683c1aa4458a..e358d3cef68d 100644
--- a/pkgs/by-name/xm/xmpp-dns/package.nix
+++ b/pkgs/by-name/xm/xmpp-dns/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "xmpp-dns";
-  version = "0.6.3";
+  version = "0.6.4";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -16,9 +16,9 @@ buildGoModule (finalAttrs: {
     owner = "mdosch";
     repo = "xmpp-dns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GLTAV8LtOtgYwb261m3gq+AwFQspFUjVl4Si/A5ZmzI=";
+    hash = "sha256-aqj6RpTuZxb5GdRoNTX2eSz9LwjNB+M/po5ZQKJv2A0=";
   };
-  vendorHash = "sha256-KFDnFD6g88zIRt08aL/0Obik70oELCDb7piKZaSXGY4=";
+  vendorHash = "sha256-vKhzDtY5zeZT2AcqdSMP/KdTIiXCFuGGLdb5VvlWXbM=";
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = "installManPage man/xmpp-dns.1";
