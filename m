From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] fishPlugins.async-prompt: add figsoda to maintainers
Date: Sun, 15 Feb 2026 16:53:38 +0000
Message-ID: <490745.patch.6ff22244c669@nixpkgs.nixlore.dev>
In-Reply-To: <490745@nixpkgs.nixlore.dev>
References: <490745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490745/commits/6ff22244c6691d314fa1d0f3e38d34257f0a735b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86e1dacc070e4252ba2ae4f265fd737af183a1cc)
---
 pkgs/shells/fish/plugins/async-prompt.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/async-prompt.nix b/pkgs/shells/fish/plugins/async-prompt.nix
index a548550ee6d0..4751ffdf5456 100644
--- a/pkgs/shells/fish/plugins/async-prompt.nix
+++ b/pkgs/shells/fish/plugins/async-prompt.nix
@@ -19,6 +19,9 @@ buildFishPlugin rec {
     description = "Make your prompt asynchronous to improve the reactivity";
     homepage = "https://github.com/acomagu/fish-async-prompt";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.samasaur ];
+    maintainers = with lib.maintainers; [
+      figsoda
+      samasaur
+    ];
   };
 }
