From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tuigreet: enable __structuredAttrs
Date: Fri, 21 Aug 2026 02:44:40 +0000
Message-ID: <554907.patch.319055219d2b@nixpkgs.nixlore.dev>
In-Reply-To: <554907@nixpkgs.nixlore.dev>
References: <554907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554907/commits/319055219d2ba38d50281b45b67ebd692ee232bb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7041f844e23e4664b4b0218d02f6e93934c06a85)
---
 pkgs/by-name/tu/tuigreet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tu/tuigreet/package.nix b/pkgs/by-name/tu/tuigreet/package.nix
index d7205525edd9..23345ce3b1b2 100644
--- a/pkgs/by-name/tu/tuigreet/package.nix
+++ b/pkgs/by-name/tu/tuigreet/package.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tuigreet";
   version = "0.11.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tuigreet";
     repo = "tuigreet";
