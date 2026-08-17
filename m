From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] vimPlugins.yankcraft-nvim: 0.1.0 -> 0.2.0
Date: Mon, 17 Aug 2026 21:21:15 +0000
Message-ID: <553716.patch.b5b630c42c5d@nixpkgs.nixlore.dev>
In-Reply-To: <553716@nixpkgs.nixlore.dev>
References: <553716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553716/commits/b5b630c42c5de6c7208fb0f4f4c06914eba18adb
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 8d7baa730ceb..72c0dc9f378c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -26039,12 +26039,12 @@ final: prev: {
 
   yankcraft-nvim = buildVimPlugin {
     pname = "yankcraft.nvim";
-    version = "0.1.0";
+    version = "0.2.0";
     src = fetchFromGitHub {
       owner = "f4z3r";
       repo = "yankcraft.nvim";
-      tag = "v0.1.0";
-      hash = "sha256-Cs69n6FSczrt6W4eigW6jYZJAQgMN5DxHUUDT2QJQ7A=";
+      tag = "v0.2.0";
+      hash = "sha256-m5XoftGwJB2YB7MuVxryYq4dolzZrHlxwJ1KLvkp9HM=";
     };
     meta.homepage = "https://github.com/f4z3r/yankcraft.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
