From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-bin-unwrapped: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:51:48 +0000
Message-ID: <594468.patch.61edc0b190d3@nixpkgs.nixlore.dev>
In-Reply-To: <594468@nixpkgs.nixlore.dev>
References: <594468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594468/commits/61edc0b190d3d71cfb57981d9b5d7265ae9b080e
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/applications/networking/browsers/firefox-bin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index fc7460f00139..6bdf3a5fb92a 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -183,5 +183,6 @@ stdenv.mkDerivation {
       lovesegfault
     ];
     mainProgram = binaryName;
+    mainDarwinApp = "${applicationName}.app";
   };
 }
