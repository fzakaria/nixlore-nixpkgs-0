From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: 0.19.1 -> 0.20.0-pre.1
Date: Sun, 27 Jul 2025 06:20:41 +0000
Message-ID: <428786.patch.528e9fbd80f6@nixpkgs.nixlore.dev>
In-Reply-To: <428786@nixpkgs.nixlore.dev>
References: <428786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428786/commits/528e9fbd80f6983d7a9bd609f503a7ab28f6ced3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopls/package.nix b/pkgs/by-name/go/gopls/package.nix
index bf31ed9b5e94..3fa97c5de94d 100644
--- a/pkgs/by-name/go/gopls/package.nix
+++ b/pkgs/by-name/go/gopls/package.nix
@@ -11,17 +11,17 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "gopls";
-  version = "0.19.1";
+  version = "0.20.0-pre.1";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "tools";
     tag = "gopls/v${finalAttrs.version}";
-    hash = "sha256-QJnLJNgFtc/MmJ5WWooKcavnPPTYuM4XhUHcbwlvMLY=";
+    hash = "sha256-3ZXJOSDdOf7mJxcBsu6uEvif/m3F2h+S+xukXdDNPVc=";
   };
 
   modRoot = "gopls";
-  vendorHash = "sha256-P5wUGXmVvaRUpzmv/SPX8OpCXOCOg6nBI544puNOWCE=";
+  vendorHash = "sha256-gi+IK2GIUWGsqzCo+kAcqWkEJgR3uMKmNG+TLJU+Zts=";
 
   # https://github.com/golang/tools/blob/9ed98faa/gopls/main.go#L27-L30
   ldflags = [ "-X main.version=v${finalAttrs.version}" ];
