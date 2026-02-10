From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] fishPlugins.async-prompt: add figsoda to maintainers
Date: Tue, 10 Feb 2026 21:37:17 +0000
Message-ID: <489217.patch.86e1dacc070e@nixpkgs.nixlore.dev>
In-Reply-To: <489217@nixpkgs.nixlore.dev>
References: <489217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489217/commits/86e1dacc070e4252ba2ae4f265fd737af183a1cc
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/async-prompt.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/async-prompt.nix b/pkgs/shells/fish/plugins/async-prompt.nix
index c8fab1f1c931..e96a8465cc0a 100644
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
