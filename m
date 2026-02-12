From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyjournal: 0.8.4 -> 0.8.6
Date: Thu, 12 Feb 2026 03:57:29 +0000
Message-ID: <489644.patch.8a8926bc33c0@nixpkgs.nixlore.dev>
In-Reply-To: <489644@nixpkgs.nixlore.dev>
References: <489644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489644/commits/8a8926bc33c0668aaea801c62bef8ce99db2dfe2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyjournal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazyjournal/package.nix b/pkgs/by-name/la/lazyjournal/package.nix
index 7a5b014e8ed7..cb7178572974 100644
--- a/pkgs/by-name/la/lazyjournal/package.nix
+++ b/pkgs/by-name/la/lazyjournal/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 let
-  version = "0.8.4";
+  version = "0.8.6";
 in
 buildGoModule {
   pname = "lazyjournal";
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "Lifailon";
     repo = "lazyjournal";
     tag = version;
-    hash = "sha256-7/eQZUht8xs8JoivLR3UNxRQ4Gajyp4vhxF4wM0GpPg=";
+    hash = "sha256-PNA0vaesOomXSzqis8tn+Thseh60iy6QdejPlJqNQzc=";
   };
 
-  vendorHash = "sha256-Wl8DmEBt1YtTk9QEvWybSWRQm0Lnfd5q3C/wg+gP33g=";
+  vendorHash = "sha256-lgCzGXOmj3KWKdktqcR+IkRFsDDdHCPhOtstpci8G/8=";
 
   ldflags = [
     "-s"
