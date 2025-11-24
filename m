From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fishPlugins.hydro: remove self from maintainers
Date: Mon, 24 Nov 2025 23:37:05 +0000
Message-ID: <464745.patch.591be9d9a70d@nixpkgs.nixlore.dev>
In-Reply-To: <464745@nixpkgs.nixlore.dev>
References: <464745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464745/commits/591be9d9a70d081c4a34c7fb0fd33df7e46aaaac
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/hydro.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/hydro.nix b/pkgs/shells/fish/plugins/hydro.nix
index 6f7619e27437..cbde3c602379 100644
--- a/pkgs/shells/fish/plugins/hydro.nix
+++ b/pkgs/shells/fish/plugins/hydro.nix
@@ -19,6 +19,6 @@ buildFishPlugin {
     description = "Ultra-pure, lag-free prompt with async Git status";
     homepage = "https://github.com/jorgebucaran/hydro";
     license = licenses.mit;
-    maintainers = with maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 }
