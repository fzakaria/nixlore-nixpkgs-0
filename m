From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gibo: 3.0.22 -> 3.0.23
Date: Mon, 26 Oct 2026 14:02:14 +0000
Message-ID: <579237.patch.6fa89df52825@nixpkgs.nixlore.dev>
In-Reply-To: <579237@nixpkgs.nixlore.dev>
References: <579237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579237/commits/6fa89df5282508164218582cb02fcf8fcc62027c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gibo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
index ea86d179ca49..231d30e176d5 100644
--- a/pkgs/by-name/gi/gibo/package.nix
+++ b/pkgs/by-name/gi/gibo/package.nix
@@ -11,16 +11,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gibo";
-  version = "3.0.22";
+  version = "3.0.23";
 
   src = fetchFromGitHub {
     owner = "simonwhitaker";
     repo = "gibo";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-oI/+bsYI7AgIbJ/FwhMrzAXqq7e45tTO6EueVXI3/+I=";
+    sha256 = "sha256-tHhxLdMH7r/nfD7idxv6YCqqqe8XzCE9Y8PATAz9GYI=";
   };
 
-  vendorHash = "sha256-/geO0XxT53Cw/s2TlvxkLfR/w8c724Z4UMrpTPcEDFM=";
+  vendorHash = "sha256-kUd54Kqb16JMXCot5QQXudezN7z6Y0J5eHUqgNCT5GM=";
 
   ldflags = [
     "-s"
