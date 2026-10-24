From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokrazy: 0-unstable-2026-09-13 -> 0-unstable-2026-10-20
Date: Sat, 24 Oct 2026 11:45:53 +0000
Message-ID: <578294.patch.3159e309af75@nixpkgs.nixlore.dev>
In-Reply-To: <578294@nixpkgs.nixlore.dev>
References: <578294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578294/commits/3159e309af75337ef453dc23b8a814dac441f372
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokrazy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index dcb4a7c83fc3..e19bb377dca9 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gokrazy";
-  version = "0-unstable-2026-09-13";
+  version = "0-unstable-2026-10-20";
 
   src = fetchFromGitHub {
     owner = "gokrazy";
     repo = "tools";
-    rev = "64f7f697dfff1a24457b00cd93ca5c30c866f34e";
-    hash = "sha256-puqXa3OpHyzPpOYuf/SicoMJTNDf0hovLE/TOhmBDSw=";
+    rev = "8e26fb9532e18e2f9c4ee86bcfdee993e7c0d3e2";
+    hash = "sha256-Ry5pTi1rs2b1vfQwExZ5wv2pKC7egVlPRGIc7q/8+w8=";
   };
 
-  vendorHash = "sha256-+9i4dlxcxXw0WpeuHhnxli2qhB6IWOc4babuJXIO4wA=";
+  vendorHash = "sha256-5CpSzJEagGNnpMa3AHRku0rD5EprQj0jM24aBFECjjw=";
 
   ldflags = [
     "-s"
