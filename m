From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deezer-enhanced: mark as vulnerable due to vendored EOL Electron https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:electronjs:electron:37.10.3:*:*:*:*:node.js:*:*&resultType=records
Date: Fri, 06 Nov 2026 21:41:46 +0000
Message-ID: <584166.patch.a68a4d0e0423@nixpkgs.nixlore.dev>
In-Reply-To: <584166@nixpkgs.nixlore.dev>
References: <584166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584166/commits/a68a4d0e0423c5de22c02953e004eb27b4eebbd0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6948c551bf5fbc073ccd8f4eec16bc6f4deb0e2f)
---
 pkgs/by-name/de/deezer-enhanced/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
index 67de6767442a..b5ac3c67ce95 100644
--- a/pkgs/by-name/de/deezer-enhanced/package.nix
+++ b/pkgs/by-name/de/deezer-enhanced/package.nix
@@ -130,6 +130,7 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.mit;
     platforms = [ "x86_64-linux" ];
     mainProgram = "deezer-enhanced";
+    knownVulnerabilities = [ "EOL vendored Electron 37.10.3" ];
     maintainers = with lib.maintainers; [ minegameYTB ];
   };
 }
