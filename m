From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.nvm: 2.2.17 -> 2.2.18
Date: Tue, 17 Nov 2026 19:06:27 +0000
Message-ID: <589617.patch.581124073d33@nixpkgs.nixlore.dev>
In-Reply-To: <589617@nixpkgs.nixlore.dev>
References: <589617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589617/commits/581124073d33b1d542426ea600816b68332d16e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/nvm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
index 306bcd8214b8..f93482bd6a6a 100644
--- a/pkgs/shells/fish/plugins/nvm.nix
+++ b/pkgs/shells/fish/plugins/nvm.nix
@@ -5,12 +5,12 @@
 }:
 buildFishPlugin (finalAttrs: {
   pname = "nvm";
-  version = "2.2.17";
+  version = "2.2.18";
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = "nvm.fish";
     tag = finalAttrs.version;
-    hash = "sha256-BNnoP9gLQuZQt/0SOOsZaYOexNN2K7PKWT/paS0BJJY=";
+    hash = "sha256-u3qhoYBDZ0zBHbD+arDxLMM8XoLQlNI+S84wnM3nDzg=";
   };
 
   meta = {
