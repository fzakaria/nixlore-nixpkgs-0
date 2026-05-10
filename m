From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: make comment more clear
Date: Sun, 10 May 2026 07:53:47 +0000
Message-ID: <518612.patch.e0101cb9cf4d@nixpkgs.nixlore.dev>
In-Reply-To: <518612@nixpkgs.nixlore.dev>
References: <518612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518612/commits/e0101cb9cf4d60dbf10c50b7a214e3f09f9252f7
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index e369d98a6426..207b9f3cc6b4 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -589,7 +589,8 @@ let
     in
     modulesPath: initialModules: args: {
       modules = filterModules modulesPath (collectStructuredModules unknownModule "" initialModules args);
-      # Intentionally not shared with `modules` above: this allows `collected`
+      # Intentionally not shared with `modules` above: this allows
+      # the return value of `collectStructuredModules`
       # to be garbage collected after `filterModules` returns.
       graph = toGraph modulesPath (collectStructuredModules unknownModule "" initialModules args);
     };
