From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:52:04 +0000
Message-ID: <594474.patch.60df07d0ec1e@nixpkgs.nixlore.dev>
In-Reply-To: <594474@nixpkgs.nixlore.dev>
References: <594474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594474/commits/60df07d0ec1e3beaba6c2cea60516c25f66f4830
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/mp/mpv/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
index c3983449ff9c..b94d918c6013 100644
--- a/pkgs/by-name/mp/mpv/package.nix
+++ b/pkgs/by-name/mp/mpv/package.nix
@@ -180,5 +180,6 @@ symlinkJoin {
       license
       ;
     mainProgram = "mpv";
+    mainDarwinApp = "mpv.app";
   };
 }
