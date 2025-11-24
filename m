From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fishPlugins.autopair: remove self from maintainers
Date: Mon, 24 Nov 2025 23:37:04 +0000
Message-ID: <464745.patch.68900949dbc7@nixpkgs.nixlore.dev>
In-Reply-To: <464745@nixpkgs.nixlore.dev>
References: <464745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464745/commits/68900949dbc7fc8d3bd24ef418cc44b69218d547
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/autopair.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/autopair.nix b/pkgs/shells/fish/plugins/autopair.nix
index d555d4ab8785..add028c2cc5c 100644
--- a/pkgs/shells/fish/plugins/autopair.nix
+++ b/pkgs/shells/fish/plugins/autopair.nix
@@ -21,7 +21,6 @@ buildFishPlugin rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       kidonng
-      pyrox0
     ];
   };
 }
