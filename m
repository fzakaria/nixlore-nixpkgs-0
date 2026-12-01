From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-mcp: 3.4.1 -> 3.6.0
Date: Tue, 01 Dec 2026 01:02:37 +0000
Message-ID: <595894.patch.3e3a9ab24486@nixpkgs.nixlore.dev>
In-Reply-To: <595894@nixpkgs.nixlore.dev>
References: <595894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595894/commits/3e3a9ab244861f6705124a8db97f4b871ef9dab1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo-mcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
index 0e128a762cac..5204f4d767c0 100644
--- a/pkgs/by-name/fo/forgejo-mcp/package.nix
+++ b/pkgs/by-name/fo/forgejo-mcp/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "forgejo-mcp";
-  version = "3.4.1";
+  version = "3.6.0";
 
   # Plain git fetch: upstream's Forgejo instance has source-archive
   # downloads disabled, so fetchFromForgejo (tarball-based) cannot be used.
   src = fetchgit {
     url = "https://git.b4mad.industries/agentic-forges/forgejo-mcp.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-01u88pwaAyy+wg4YhCeHQqoODNeUonhkRiH1pGDhkK0=";
+    hash = "sha256-E2OlsNr9SLLPPg2ZRQW5j6YXm82EW8mlELQSqym7jAA=";
   };
 
-  vendorHash = "sha256-pz0K4AMoUJjbVjVjOI9mbR1P+8rolehijF1x+3YP6VI=";
+  vendorHash = "sha256-343U6Gl6GMee7uWDXP/4b0xlKi22b31VUNAhLgwG/Z4=";
 
   ldflags = [
     "-s"
