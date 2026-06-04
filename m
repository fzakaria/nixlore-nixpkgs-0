From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] ktactilefeedback: set strictDeps
Date: Thu, 04 Jun 2026 22:19:45 +0000
Message-ID: <528151.patch.9f7925cc5376@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151/commits/9f7925cc5376e40534f3e2628b74cfd7d8244969
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktactilefeedback/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/kt/ktactilefeedback/package.nix b/pkgs/by-name/kt/ktactilefeedback/package.nix
index 42134dd0900d..d31cf1eaf962 100644
--- a/pkgs/by-name/kt/ktactilefeedback/package.nix
+++ b/pkgs/by-name/kt/ktactilefeedback/package.nix
@@ -10,6 +10,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "ktactilefeedback";
   version = "0-unstable-2025-07-25";
+  strictDeps = true;
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
