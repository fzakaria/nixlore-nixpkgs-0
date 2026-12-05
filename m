From: "Vincent Haupert" <vincent.haupert@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ragenix: 2025.03.09 -> 2026.12.03
Date: Sat, 05 Dec 2026 14:03:19 +0000
Message-ID: <597939.patch.a1b10c2e267c@nixpkgs.nixlore.dev>
In-Reply-To: <597939@nixpkgs.nixlore.dev>
References: <597939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597939/commits/a1b10c2e267c21958b858027ba6d2ded0b12aa79
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6fc5416d15abdbfb893370e065db8846df22b2a)
---
 pkgs/by-name/ra/ragenix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ragenix/package.nix b/pkgs/by-name/ra/ragenix/package.nix
index 538771fa0b74..03a07febf06e 100644
--- a/pkgs/by-name/ra/ragenix/package.nix
+++ b/pkgs/by-name/ra/ragenix/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ragenix";
-  version = "2025.03.09";
+  version = "2026.12.03";
 
   src = fetchFromGitHub {
     owner = "yaxitech";
     repo = "ragenix";
     tag = finalAttrs.version;
-    hash = "sha256-iQf1WdNxaApOFHIx4RLMRZ4f8g+8Xp0Z1/E/Mz2rLxY=";
+    hash = "sha256-NaRpoXujMm4is3ixIBKMg7uBmQj/qXHeZt4jXAO8+Uo=";
   };
 
-  cargoHash = "sha256-aM7kjyJJ8h4Yd1k2FTE8Vk/ezAXcCbfdAPxuNewptNQ=";
+  cargoHash = "sha256-W7y8uACqOjRQXYFikFImk3eQNJNvhOlyMA1COVU5Uyk=";
 
   env.RAGENIX_NIX_BIN_PATH = lib.getExe nix;
 
