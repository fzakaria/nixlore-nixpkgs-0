From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keybase-gui: Mark as vulnerable due to vendored Electron 39 https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:electronjs:electron:39.2.7:*:*:*:*:node.js:*:*&resultType=records
Date: Fri, 06 Nov 2026 16:37:31 +0000
Message-ID: <584083.patch.c29aad1dc3f6@nixpkgs.nixlore.dev>
In-Reply-To: <584083@nixpkgs.nixlore.dev>
References: <584083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584083/commits/c29aad1dc3f67c17d23b9589935901e762ec9594
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keybase-gui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ke/keybase-gui/package.nix b/pkgs/by-name/ke/keybase-gui/package.nix
index 9a4162a07d22..e4bb751ec300 100644
--- a/pkgs/by-name/ke/keybase-gui/package.nix
+++ b/pkgs/by-name/ke/keybase-gui/package.nix
@@ -161,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
       shofius
       ryand56
     ];
+    knownVulnerabilities = [ "EOL vendored Electron 39.2.7" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsd3;
   };
