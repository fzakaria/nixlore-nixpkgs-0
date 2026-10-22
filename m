From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upcloud-cli: 3.36.0 -> 3.37.0
Date: Thu, 22 Oct 2026 00:04:25 +0000
Message-ID: <577123.patch.e188f10a2f2e@nixpkgs.nixlore.dev>
In-Reply-To: <577123@nixpkgs.nixlore.dev>
References: <577123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577123/commits/e188f10a2f2e6c32fd003e09e20318273bc3cbd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upcloud-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/upcloud-cli/package.nix b/pkgs/by-name/up/upcloud-cli/package.nix
index 347dab635851..49a1e52e6706 100644
--- a/pkgs/by-name/up/upcloud-cli/package.nix
+++ b/pkgs/by-name/up/upcloud-cli/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "upcloud-cli";
-  version = "3.36.0";
+  version = "3.37.0";
 
   src = fetchFromGitHub {
     owner = "UpCloudLtd";
     repo = "upcloud-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3wi9XKQdi/5ySUYWhGYnOeFGgb6GvDqTwk5xZ2Yf0JI=";
+    hash = "sha256-B/ghzQqtsL13mB/8mU+lEu2jnDtrYp/k5sLer/4abjI=";
   };
 
-  vendorHash = "sha256-TZjgIBV9o8hNB9dUsWx1/0d28IuGckuLXxGwAlE6CIE=";
+  vendorHash = "sha256-zxGUCx4vnfqruLQZMerpMdHVgbF058Llglg84YnYUrM=";
 
   ldflags = [
     "-s -w -X github.com/UpCloudLtd/upcloud-cli/v3/internal/config.Version=${finalAttrs.version}"
