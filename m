From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] cypress: mark as insecure
Date: Wed, 02 Sep 2026 20:26:44 +0000
Message-ID: <559276.patch.b47dfdbc9715@nixpkgs.nixlore.dev>
In-Reply-To: <559276@nixpkgs.nixlore.dev>
References: <559276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559276/commits/b47dfdbc97153b670006a55596f8251ab49a4ee2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aac96db68db96bfff4a3d95651659f0a551aa11c)
---
 pkgs/by-name/cy/cypress/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cy/cypress/package.nix b/pkgs/by-name/cy/cypress/package.nix
index 0bc132727e15..a30cb75e9ce9 100644
--- a/pkgs/by-name/cy/cypress/package.nix
+++ b/pkgs/by-name/cy/cypress/package.nix
@@ -127,5 +127,8 @@ stdenv.mkDerivation rec {
       Crafter
       jonhermansen
     ];
+    knownVulnerabilities = [
+      "Uses Electron 37.6.0, EOL on October 4, 2025, Several CVEs known."
+    ];
   };
 }
