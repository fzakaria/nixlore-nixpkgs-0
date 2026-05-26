From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: 0.22.0 -> 0.23.0-pre.1
Date: Tue, 26 May 2026 21:58:16 +0000
Message-ID: <524605.patch.0dc5f919df80@nixpkgs.nixlore.dev>
In-Reply-To: <524605@nixpkgs.nixlore.dev>
References: <524605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524605/commits/0dc5f919df8059c91568a57dd5e2c6553c32c677
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopls/package.nix b/pkgs/by-name/go/gopls/package.nix
index fc32575b4948..7160d6228dfe 100644
--- a/pkgs/by-name/go/gopls/package.nix
+++ b/pkgs/by-name/go/gopls/package.nix
@@ -11,17 +11,17 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "gopls";
-  version = "0.22.0";
+  version = "0.23.0-pre.1";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "tools";
     tag = "gopls/v${finalAttrs.version}";
-    hash = "sha256-JO3FHKBjAGPPuVvrgdc4RZJreiPHbZp+4RwiZubusVg=";
+    hash = "sha256-vbNWmA5uuY893LkxMevtScepv3lNwl3eVWPB5Nk+tp4=";
   };
 
   modRoot = "gopls";
-  vendorHash = "sha256-mZvjoEgVZ5iNTiduLEC3Oy4RCcxEdVlN6a0Us47IdIQ=";
+  vendorHash = "sha256-x/S9GZ5VMXzQvOFUT5WuSk3vtdxZY7PRySxoUZXhvk0=";
 
   # https://github.com/golang/tools/blob/9ed98faa/gopls/main.go#L27-L30
   ldflags = [ "-X main.version=v${finalAttrs.version}" ];
