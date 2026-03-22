From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trickster: 1.1.5 -> 2.2.2
Date: Sun, 22 Mar 2026 20:33:09 +0000
Message-ID: <502300.patch.2fa742fa0b9c@nixpkgs.nixlore.dev>
In-Reply-To: <502300@nixpkgs.nixlore.dev>
References: <502300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502300/commits/2fa742fa0b9cfc2d5e0bc26d86924d1e63a5ad82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trickster/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trickster/package.nix b/pkgs/by-name/tr/trickster/package.nix
index 3898acf5c55e..19bf0e3cc07a 100644
--- a/pkgs/by-name/tr/trickster/package.nix
+++ b/pkgs/by-name/tr/trickster/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule rec {
   pname = "trickster";
-  version = "1.1.5";
+  version = "2.2.2";
   rev = "4595bd6a1ae1165ef497251ad85c646dadc8a925";
 
   src = fetchFromGitHub {
     owner = "trickstercache";
     repo = "trickster";
     rev = "v${version}";
-    sha256 = "sha256-BRD8IF3s9RaDorVtXRvbKLVVVXWiEQTQyKBR9jFo1eM=";
+    sha256 = "sha256-Cq02EJE8bCSVj2iwGREqKUu6zWOm3MxqGKhY195o4s0=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-+mCGkS33zfaKe70lJu4XJSBx/V9GeBjOwYsBY0r9IGQ=";
 
   subPackages = [ "cmd/trickster" ];
 
