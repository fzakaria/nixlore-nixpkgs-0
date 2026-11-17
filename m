From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-arch-lint: 1.19.1 -> 1.19.2
Date: Tue, 17 Nov 2026 18:49:46 +0000
Message-ID: <589609.patch.5961fa518f42@nixpkgs.nixlore.dev>
In-Reply-To: <589609@nixpkgs.nixlore.dev>
References: <589609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589609/commits/5961fa518f423ce858c1c2467a0e09f79231b327
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-arch-lint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-arch-lint/package.nix b/pkgs/by-name/go/go-arch-lint/package.nix
index fcdc4e52074f..fb46ffeeffaf 100644
--- a/pkgs/by-name/go/go-arch-lint/package.nix
+++ b/pkgs/by-name/go/go-arch-lint/package.nix
@@ -14,16 +14,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "go-arch-lint";
-  version = "1.19.1";
+  version = "1.19.2";
 
   src = fetchFromGitHub {
     owner = "fe3dback";
     repo = "go-arch-lint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aeLM1pG81pmq+H7mmFYjvf8bXISBztuPPhKh9waS8qg=";
+    hash = "sha256-8P9BqA03F6xvrMMOYqBlIH5bgScgUEgJd6g51nTJb7Y=";
   };
 
-  vendorHash = "sha256-USP8gFDd4ii8yO/dch3OHVrDsVUy4HgRxBvnFwAbHeU=";
+  vendorHash = "sha256-ZHgggZ97U89Kz8qMNsCPTFvVtfSQ2WmFc7bg+Q9Amf4=";
 
   nativeBuildInputs = [ installShellFiles ];
 
