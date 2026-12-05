From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipp-usb: enable structuredAttrs
Date: Sat, 05 Dec 2026 16:55:30 +0000
Message-ID: <598021.patch.76cf6c4c5279@nixpkgs.nixlore.dev>
In-Reply-To: <598021@nixpkgs.nixlore.dev>
References: <598021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598021/commits/76cf6c4c527955615e5d1ce20040ec1829a540f7
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipp-usb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ip/ipp-usb/package.nix b/pkgs/by-name/ip/ipp-usb/package.nix
index 7766f93b23b5..69f53363702c 100644
--- a/pkgs/by-name/ip/ipp-usb/package.nix
+++ b/pkgs/by-name/ip/ipp-usb/package.nix
@@ -51,6 +51,8 @@ buildGoModule (finalAttrs: {
     make install DESTDIR=$out
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Daemon to use the IPP everywhere protocol with USB printers";
     mainProgram = "ipp-usb";
