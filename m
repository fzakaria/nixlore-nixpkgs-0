From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bitwarden-cli: add xiaoxiangmoe as maintainer
Date: Thu, 16 Oct 2025 17:34:26 +0000
Message-ID: <452659.patch.f0a6fe9e54e1@nixpkgs.nixlore.dev>
In-Reply-To: <452659@nixpkgs.nixlore.dev>
References: <452659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452659/commits/f0a6fe9e54e13997fa2e26e3bea6be86246643eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 299202371c1b84c86ac6e57c9bcc5a75b572af1b)
---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index 85ee2cb8631f..5e3d3a55a717 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -104,6 +104,9 @@ buildNpmPackage rec {
     homepage = "https://bitwarden.com";
     license = lib.licenses.gpl3Only;
     mainProgram = "bw";
-    maintainers = with lib.maintainers; [ dotlambda ];
+    maintainers = with lib.maintainers; [
+      xiaoxiangmoe
+      dotlambda
+    ];
   };
 }
