From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deezer-enhanced: mark as vulnerable due to vendored EOL Electron https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:electronjs:electron:37.10.3:*:*:*:*:node.js:*:*&resultType=records
Date: Fri, 06 Nov 2026 16:37:32 +0000
Message-ID: <584083.patch.6948c551bf5f@nixpkgs.nixlore.dev>
In-Reply-To: <584083@nixpkgs.nixlore.dev>
References: <584083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584083/commits/6948c551bf5fbc073ccd8f4eec16bc6f4deb0e2f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
