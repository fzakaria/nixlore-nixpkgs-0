From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] space-station-14-launcher: add gaming team
Date: Mon, 05 Oct 2026 09:49:03 +0000
Message-ID: <570451.patch.293f02ad05eb@nixpkgs.nixlore.dev>
In-Reply-To: <570451@nixpkgs.nixlore.dev>
References: <570451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570451/commits/293f02ad05eb585c7333782ac57331603adf4ee9
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/space-station-14-launcher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index 5d967513aeb4..586e217f85e9 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -133,5 +133,6 @@ buildDotnetModule {
     maintainers = [ lib.maintainers.coca ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "SS14.Launcher";
+    teams = [ lib.teams.gaming ];
   };
 }
