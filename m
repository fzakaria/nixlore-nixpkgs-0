From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-avahi-cname: 2.6.1 -> 2.7.0
Date: Thu, 29 Oct 2026 06:33:33 +0000
Message-ID: <580397.patch.2f5ab6a5f6b5@nixpkgs.nixlore.dev>
In-Reply-To: <580397@nixpkgs.nixlore.dev>
References: <580397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580397/commits/2f5ab6a5f6b5e9f59ba851bff1906929fab57563
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/grishy/go-avahi-cname/releases/tag/v2.7.0
---
 pkgs/by-name/go/go-avahi-cname/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/go-avahi-cname/package.nix b/pkgs/by-name/go/go-avahi-cname/package.nix
index d71c450ccc83..1235102256ec 100644
--- a/pkgs/by-name/go/go-avahi-cname/package.nix
+++ b/pkgs/by-name/go/go-avahi-cname/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "go-avahi-cname";
-  version = "2.6.1";
+  version = "2.7.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "grishy";
     repo = "go-avahi-cname";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MeEytTRZF5zpfWYNzvqiMdjvf6IJpS1t5V7+D08GjAY=";
+    hash = "sha256-X3v+7ymiYENfsFJirVWtA8IETlT56ztPgEm7W2cPzLs=";
   };
 
-  vendorHash = "sha256-vbIHB9u9Ftwdw7rHnj6rkk/ABmESNvOgp0hixeWVnkI=";
+  vendorHash = "sha256-4ZHzgYjwg8ye94hoEMmQibEzbGQb/lilq2PbYPCHyhY=";
 
   ldflags = [
     "-w"
