From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keybase-gui: Mark as vulnerable due to vendored Electron 39 https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:electronjs:electron:39.2.7:*:*:*:*:node.js:*:*&resultType=records
Date: Fri, 06 Nov 2026 21:41:45 +0000
Message-ID: <584166.patch.81e5a20a33fa@nixpkgs.nixlore.dev>
In-Reply-To: <584166@nixpkgs.nixlore.dev>
References: <584166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584166/commits/81e5a20a33fa2b35983ea137f224c5ae36155dcf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c29aad1dc3f67c17d23b9589935901e762ec9594)
---
 pkgs/tools/security/keybase/gui.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index dc3ae3bec622..edb376282186 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -156,6 +156,7 @@ stdenv.mkDerivation rec {
       shofius
       ryand56
     ];
+    knownVulnerabilities = [ "EOL vendored Electron 39.2.7" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsd3;
   };
