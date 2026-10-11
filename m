From: "Sergio Idarraga Aguirre" <sergioidarraga2110@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.toggable-term-nvim: 0-unstable-2026-10-05 -> 0-unstable-2026-10-11
Date: Sun, 11 Oct 2026 16:34:42 +0000
Message-ID: <572881.patch.8ba2600c3e63@nixpkgs.nixlore.dev>
In-Reply-To: <572881@nixpkgs.nixlore.dev>
References: <572881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572881/commits/8ba2600c3e6380e6dd05f8b4a0d92155e42729cd
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sergioia-dev/toggable-term-nvim

Assisted-by: Pi 0.86.1 (deepseek-flash)
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0254b17d5cd6..ceee2affd865 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -18446,12 +18446,12 @@ final: prev: {
 
   toggable-term-nvim = buildVimPlugin {
     pname = "toggable-term-nvim";
-    version = "0-unstable-2026-10-05";
+    version = "0-unstable-2026-10-11";
     src = fetchFromGitHub {
       owner = "sergioia-dev";
       repo = "toggable-term-nvim";
-      rev = "713633355ced060f5337e6ce5271db67367bbf16";
-      hash = "sha256-Bs3elJzzzi1WiqwP0TnXEkUdwjizO2OckaNBTX6iGRM=";
+      rev = "f16258898a1fe879ad69402edeb9915518cd691b";
+      hash = "sha256-Maco2xfRvwxCXHAZQ3bMdCbqhhOBHd+92tegEvgdrg0=";
     };
     meta.homepage = "https://github.com/sergioia-dev/toggable-term-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
