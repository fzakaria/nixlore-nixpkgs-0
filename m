From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cyclonedx-cli: move ownership to ctrl-os team
Date: Wed, 12 Nov 2025 13:16:34 +0000
Message-ID: <460921.patch.c9f83c5a7112@nixpkgs.nixlore.dev>
In-Reply-To: <460921@nixpkgs.nixlore.dev>
References: <460921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460921/commits/c9f83c5a7112eb551e329fcdac59df66904a410c
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclonedx-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cy/cyclonedx-cli/package.nix b/pkgs/by-name/cy/cyclonedx-cli/package.nix
index c7272287c111..857cfd9976ee 100644
--- a/pkgs/by-name/cy/cyclonedx-cli/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-cli/package.nix
@@ -34,7 +34,7 @@ buildDotnetModule rec {
     homepage = "https://github.com/CycloneDX/cyclonedx-cli";
     changelog = "https://github.com/CycloneDX/cyclonedx-cli/releases/tag/v${version}";
     maintainers = with lib.maintainers; [ thillux ];
-    teams = [ lib.teams.cyberus ];
+    teams = [ lib.teams.ctrl-os ];
     license = lib.licenses.asl20;
     platforms = with lib.platforms; (linux ++ darwin);
     mainProgram = "cyclonedx";
