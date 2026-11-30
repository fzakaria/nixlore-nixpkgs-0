From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.nvm: 2.2.18 -> 3.0.0
Date: Mon, 30 Nov 2026 07:34:03 +0000
Message-ID: <595442.patch.e3efcb5952fb@nixpkgs.nixlore.dev>
In-Reply-To: <595442@nixpkgs.nixlore.dev>
References: <595442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595442/commits/e3efcb5952fb9c2a36101e169ecb2b7cba43d344
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/nvm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
index f93482bd6a6a..930d3570df3e 100644
--- a/pkgs/shells/fish/plugins/nvm.nix
+++ b/pkgs/shells/fish/plugins/nvm.nix
@@ -5,12 +5,12 @@
 }:
 buildFishPlugin (finalAttrs: {
   pname = "nvm";
-  version = "2.2.18";
+  version = "3.0.0";
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = "nvm.fish";
     tag = finalAttrs.version;
-    hash = "sha256-u3qhoYBDZ0zBHbD+arDxLMM8XoLQlNI+S84wnM3nDzg=";
+    hash = "sha256-LyIsLe/NFsVb8rH7NpHqweuqO6QZDmS5I/AYRy7tXPs=";
   };
 
   meta = {
