From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] vimPlugins.boolean-toggle-nvim: 0.5.0-1 -> 0.5.1-1
Date: Tue, 10 Nov 2026 21:58:21 +0000
Message-ID: <586430.patch.aca31fd4427f@nixpkgs.nixlore.dev>
In-Reply-To: <586430@nixpkgs.nixlore.dev>
References: <586430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586430/commits/aca31fd4427fb871843485511ee2aa1a11d9b063
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b600768e1e24..d11603eb0579 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -2185,12 +2185,12 @@ final: prev: {
 
   boolean-toggle-nvim = buildVimPlugin {
     pname = "boolean-toggle.nvim";
-    version = "0.5.0-1";
+    version = "0.5.1-1";
     src = fetchFromGitHub {
       owner = "DrKJeff16";
       repo = "boolean-toggle.nvim";
-      tag = "v0.5.0-1";
-      hash = "sha256-93ppL2JP2K+lfeCtJG0R8YW6cLk8JJrPa5RAGKnzOlE=";
+      tag = "v0.5.1-1";
+      hash = "sha256-tNVqwGS7fyNE1qvcaItYqY4oO755nWG7XjB2CBPOuZU=";
     };
     meta.homepage = "https://github.com/DrKJeff16/boolean-toggle.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-2.0-only";
