From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searchix: 0.4.10 -> 0.4.11
Date: Tue, 24 Nov 2026 12:15:59 +0000
Message-ID: <592545.patch.412579febf38@nixpkgs.nixlore.dev>
In-Reply-To: <592545@nixpkgs.nixlore.dev>
References: <592545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592545/commits/412579febf38b6e7efddafdf8e98070ce4be1725
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searchix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searchix/package.nix b/pkgs/by-name/se/searchix/package.nix
index 14a451ebe150..c14affedaec0 100644
--- a/pkgs/by-name/se/searchix/package.nix
+++ b/pkgs/by-name/se/searchix/package.nix
@@ -18,16 +18,16 @@ in
 
 buildGoModule (finalAttrs: {
   pname = "searchix";
-  version = "0.4.10";
+  version = "0.4.11";
 
   src = fetchFromCodeberg {
     owner = "alinnow";
     repo = "searchix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TO+PaNovMJ6WzZoc6iYJ9jfLzZXZ3y4GwqcMm+afD/o=";
+    hash = "sha256-XnkUgUxy9Fkrg8F3jxM2KbaR1wKUWFJD3bDY/okDfMA=";
   };
 
-  vendorHash = "sha256-TveAe1aUYLUQuZQXCBYYFx0d0+Ql+IxFn9C9cFNsRAw=";
+  vendorHash = "sha256-jPXG3Fn6FtAPVhJKaBIg27/SeHotOguqmQ87ulFtyg4=";
 
   overrideModAttrs = old: {
     # netdb.go allows /etc/protocols and /etc/services to not exist and happily proceeds, but it panic()s if they exist but return permission denied.
