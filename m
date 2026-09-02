From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] inav-configurator: mark as insecure due to EOL Electron
Date: Wed, 02 Sep 2026 20:26:42 +0000
Message-ID: <559276.patch.96326e280185@nixpkgs.nixlore.dev>
In-Reply-To: <559276@nixpkgs.nixlore.dev>
References: <559276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559276/commits/96326e28018561142c27ef385eb69971619b94c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35e74831d475dab80cef9a8a7bdb1eb67db50454)
---
 pkgs/by-name/in/inav-configurator/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/inav-configurator/package.nix b/pkgs/by-name/in/inav-configurator/package.nix
index ffb5ad7d11e6..a3aaae2f6837 100644
--- a/pkgs/by-name/in/inav-configurator/package.nix
+++ b/pkgs/by-name/in/inav-configurator/package.nix
@@ -79,5 +79,8 @@ stdenv.mkDerivation rec {
       wucke13
     ];
     platforms = lib.platforms.linux;
+    knownVulnerabilities = [
+      "Uses Electron 38.7.2, EOL on 28-Jan-2026, with several known CVEs."
+    ];
   };
 }
