From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-c8y-cli: 2.56.0 -> 2.56.1
Date: Sat, 24 Oct 2026 18:14:14 +0000
Message-ID: <578419.patch.b95864cda156@nixpkgs.nixlore.dev>
In-Reply-To: <578419@nixpkgs.nixlore.dev>
References: <578419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578419/commits/b95864cda156a16f0739858c64f8cf7ce74f1fb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-c8y-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-c8y-cli/package.nix b/pkgs/by-name/go/go-c8y-cli/package.nix
index 65fd197e7211..74eb93d372ef 100644
--- a/pkgs/by-name/go/go-c8y-cli/package.nix
+++ b/pkgs/by-name/go/go-c8y-cli/package.nix
@@ -11,14 +11,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-c8y-cli";
-  version = "2.56.0";
+  version = "2.56.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "reubenmiller";
     repo = "go-c8y-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IQjPN5vkl+JK0XMpX9ILjHg8Crf5vq+caJHXMJP8UKA=";
+    hash = "sha256-dmR+1wTRTzrgrl1vAwDIQvcbTbKuYqL9klnjhSMES+w=";
   };
 
   vendorHash = "sha256-k9TWPmrt7dFLjuOtUMXXzEMztQo5kLjgd2RdjPPlmKM=";
