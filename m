From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:52:21 +0000
Message-ID: <594481.patch.565782157376@nixpkgs.nixlore.dev>
In-Reply-To: <594481@nixpkgs.nixlore.dev>
References: <594481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594481/commits/565782157376100ee435be519995edda25a588d9
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/zo/zoom-us/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 624872e803ca..d1ea4ce4d464 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -144,6 +144,7 @@ let
         ryan4yin
       ];
       mainProgram = "zoom";
+      mainDarwinApp = "zoom.us.app";
     };
   };
 
