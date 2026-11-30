From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infracost: 0.10.50 -> 0.10.54
Date: Mon, 30 Nov 2026 05:09:22 +0000
Message-ID: <595384.patch.6ab4fc44f909@nixpkgs.nixlore.dev>
In-Reply-To: <595384@nixpkgs.nixlore.dev>
References: <595384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595384/commits/6ab4fc44f909e745d0d61d3071ef1871dddb6688
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infracost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/infracost/package.nix b/pkgs/by-name/in/infracost/package.nix
index 79849628e72b..db4556e9183a 100644
--- a/pkgs/by-name/in/infracost/package.nix
+++ b/pkgs/by-name/in/infracost/package.nix
@@ -8,15 +8,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "infracost";
-  version = "0.10.50";
+  version = "0.10.54";
 
   src = fetchFromGitHub {
     owner = "infracost";
     rev = "v${finalAttrs.version}";
     repo = "infracost";
-    sha256 = "sha256-6uvs3nqKiRdO0dcSFnE7mT2z0Pt3cZg794vjTZX45cI=";
+    sha256 = "sha256-PUY1onSRo7AcLAHFr9jXPhJ9/+baCURny9BFxg88I4M=";
   };
-  vendorHash = "sha256-cLj/m0jdfObgzt0um/AFrlIr3g41l41HNX8ABexAAqE=";
+  vendorHash = "sha256-q9YwhGIqy6k93OcxR8uxGzYQKPQISsUFA3h9lJqfRQc=";
 
   ldflags = [
     "-s"
