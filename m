From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infracost: 0.10.50 -> 0.10.51
Date: Mon, 30 Nov 2026 05:09:22 +0000
Message-ID: <595384.patch.50a52b11424f@nixpkgs.nixlore.dev>
In-Reply-To: <595384@nixpkgs.nixlore.dev>
References: <595384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595384/commits/50a52b11424f33f0bc735f3a337339c36aa3b5ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infracost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/infracost/package.nix b/pkgs/by-name/in/infracost/package.nix
index 79849628e72b..08d47840084c 100644
--- a/pkgs/by-name/in/infracost/package.nix
+++ b/pkgs/by-name/in/infracost/package.nix
@@ -8,15 +8,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "infracost";
-  version = "0.10.50";
+  version = "0.10.51";
 
   src = fetchFromGitHub {
     owner = "infracost";
     rev = "v${finalAttrs.version}";
     repo = "infracost";
-    sha256 = "sha256-6uvs3nqKiRdO0dcSFnE7mT2z0Pt3cZg794vjTZX45cI=";
+    sha256 = "sha256-ppQGhQvuxzlDq4aBT/BZTcIRZiT4aXYjXdWxcAkmeys=";
   };
-  vendorHash = "sha256-cLj/m0jdfObgzt0um/AFrlIr3g41l41HNX8ABexAAqE=";
+  vendorHash = "sha256-lZiTj5gfUG6QjPBu11Ls/o8MixlCU7lPsLt9Cex85cU=";
 
   ldflags = [
     "-s"
