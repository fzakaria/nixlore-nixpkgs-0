From: "beeelias" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] cadence-allegro-free: fix nixfmt categories formatting
Date: Fri, 22 May 2026 00:45:57 +0000
Message-ID: <522856.patch.b3751f1b1f6b@nixpkgs.nixlore.dev>
In-Reply-To: <522856@nixpkgs.nixlore.dev>
References: <522856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522856/commits/b3751f1b1f6b1f61ed20af0d8c79f22eb0945b43
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadence-allegro-free/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cadence-allegro-free/package.nix b/pkgs/by-name/ca/cadence-allegro-free/package.nix
index 728ca55ea747..c9aaefad4cf1 100644
--- a/pkgs/by-name/ca/cadence-allegro-free/package.nix
+++ b/pkgs/by-name/ca/cadence-allegro-free/package.nix
@@ -126,7 +126,11 @@ let
     comment = "Cadence Allegro X Free PCB Viewer (Wine)";
     exec = "allegro-run";
     icon = "applications-engineering";
-    categories = [ "Electronics" "Engineering" "Science" ];
+    categories = [
+      "Electronics"
+      "Engineering"
+      "Science"
+    ];
     terminal = false;
   };
 in
