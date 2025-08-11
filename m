From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-clap: don't build xtask
Date: Mon, 11 Aug 2025 14:29:13 +0000
Message-ID: <432828.patch.d7d6c0f3429c@nixpkgs.nixlore.dev>
In-Reply-To: <432828@nixpkgs.nixlore.dev>
References: <432828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432828/commits/d7d6c0f3429c2f3439ca678b32c1c6fe6cfc4172
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/vim-clap/default.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
index 270455c399f0..3205d60a00e6 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
@@ -48,6 +48,8 @@ let
       })
     ];
 
+    cargoBuildFlags = [ "-p maple" ];
+
     buildInputs = [
       libgit2
       zlib
