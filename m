From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.async-prompt: 1.2.0 -> 1.3.0
Date: Mon, 05 Jan 2026 14:22:47 +0000
Message-ID: <477166.patch.745bb065e609@nixpkgs.nixlore.dev>
In-Reply-To: <477166@nixpkgs.nixlore.dev>
References: <477166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477166/commits/745bb065e6090c002f967022e8532b13b34bc921
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/async-prompt.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/async-prompt.nix b/pkgs/shells/fish/plugins/async-prompt.nix
index 61285a90c84c..d26d65f7c328 100644
--- a/pkgs/shells/fish/plugins/async-prompt.nix
+++ b/pkgs/shells/fish/plugins/async-prompt.nix
@@ -6,13 +6,13 @@
 
 buildFishPlugin rec {
   pname = "async-prompt";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "acomagu";
     repo = "fish-async-prompt";
     rev = "v${version}";
-    hash = "sha256-B7Ze0a5Zp+5JVsQUOv97mKHh5wiv3ejsDhJMrK7YOx4=";
+    hash = "sha256-HWW9191RP//48HkAHOZ7kAAAPSBKZ+BW2FfCZB36Y+g=";
   };
 
   meta = {
