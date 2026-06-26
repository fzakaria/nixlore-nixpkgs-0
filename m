From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarr: add nyanloutre to maintainers
Date: Fri, 26 Jun 2026 14:04:41 +0000
Message-ID: <535688.patch.f1b3c3631f2f@nixpkgs.nixlore.dev>
In-Reply-To: <535688@nixpkgs.nixlore.dev>
References: <535688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535688/commits/f1b3c3631f2f4d2d9b49c3920893bcf93f320d3f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 930a6c12a48308924a664204d95734aa4f95637d)
---
 pkgs/by-name/so/sonarr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index bf57a8909720..eb437a1f8c82 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -208,6 +208,7 @@ buildDotnetModule {
       tie
       niklaskorz
       karaolidis
+      nyanloutre
     ];
     mainProgram = "Sonarr";
     # platforms inherited from dotnet-sdk.
