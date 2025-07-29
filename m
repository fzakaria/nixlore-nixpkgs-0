From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dep-scan: add ngi team
Date: Tue, 29 Jul 2025 01:37:26 +0000
Message-ID: <429238.patch.46879c2cf013@nixpkgs.nixlore.dev>
In-Reply-To: <429238@nixpkgs.nixlore.dev>
References: <429238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429238/commits/46879c2cf0132afbad1b5ba6eac2153345b3d199
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dep-scan is an ngi project. We would like to know about it :)

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/de/dep-scan/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 10bcae2eea10..bd5eb2b73298 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -70,6 +70,7 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/owasp-dep-scan/dep-scan/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    teams = [ lib.teams.ngi ];
     mainProgram = "dep-scan";
   };
 }
