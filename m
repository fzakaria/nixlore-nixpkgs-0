From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sish: 4.0.0 -> 4.1.1
Date: Wed, 18 Nov 2026 16:16:22 +0000
Message-ID: <589979.patch.34a8b2268653@nixpkgs.nixlore.dev>
In-Reply-To: <589979@nixpkgs.nixlore.dev>
References: <589979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589979/commits/34a8b226865306735fd4b45ddff134fba3406e69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sish/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sish/package.nix b/pkgs/by-name/si/sish/package.nix
index 2f39164f8f88..716979dc4d59 100644
--- a/pkgs/by-name/si/sish/package.nix
+++ b/pkgs/by-name/si/sish/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "sish";
-  version = "4.0.0";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "antoniomika";
     repo = "sish";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MI43Wlan6jZXemEiuThZP13JpPy+YKqzOXudV+pi16k=";
+    hash = "sha256-wT3mjV5k4cQjXq2UWVdxZpqAvs42RgsRxN4rn+pH01E=";
   };
 
-  vendorHash = "sha256-MctSqmXwQsHyq9qHV2uo/J05JG7QDh86+6rVIZG2cQw=";
+  vendorHash = "sha256-iEm9nYsXVLkEJWtGBQ5B909T/X1h2+0ySuS82m/of38=";
 
   ldflags = [
     "-s"
