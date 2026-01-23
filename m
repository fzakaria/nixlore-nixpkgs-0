From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.evergarden-nvim: 0-unstable-2026-01-11 -> 0-unstable-2026-01-21
Date: Fri, 23 Jan 2026 21:02:43 +0000
Message-ID: <483179.patch.68854091176a@nixpkgs.nixlore.dev>
In-Reply-To: <483179@nixpkgs.nixlore.dev>
References: <483179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483179/commits/68854091176aecb7e783f703ac806230cd73de35
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0660aa87a57e..18b4f7be71bc 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5074,11 +5074,11 @@ final: prev: {
 
   evergarden-nvim = buildVimPlugin {
     pname = "evergarden-nvim";
-    version = "0-unstable-2026-01-11";
+    version = "0-unstable-2026-01-21";
     src = fetchgit {
       url = "https://codeberg.org/evergarden/nvim";
-      rev = "124f7d142ed328fe413888b10ae39d94ee695560";
-      hash = "sha256-TeWsXdiCbNCFWMgCixDIu2yQ7R8uTWVScben6rOPsx8=";
+      rev = "b49ee5bef999955e688ea883a1f7b14cd41de8b4";
+      hash = "sha256-55iIlWrwqtaAaOPbgmKXd5d9U4Y9ICBRJudh2VSNRxg=";
     };
     meta.homepage = "https://codeberg.org/evergarden/nvim";
     meta.hydraPlatforms = [ ];
