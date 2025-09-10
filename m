From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tmuxPlugins.catppuccin: remove `jnsgruk` as a maintainer
Date: Wed, 10 Sep 2025 13:47:44 +0000
Message-ID: <441778.patch.f4ab269753bc@nixpkgs.nixlore.dev>
In-Reply-To: <441778@nixpkgs.nixlore.dev>
References: <441778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441778/commits/f4ab269753bc925a48c6e7689b51214498032f98
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index cbde8d37acae..45e3a20cb3c5 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -127,7 +127,7 @@ in
       description = "Soothing pastel theme for Tmux";
       license = licenses.mit;
       platforms = platforms.unix;
-      maintainers = with maintainers; [ jnsgruk ];
+      maintainers = with maintainers; [ ];
     };
   };
 
