From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: 0-unstable-2026-10-02 -> 0-unstable-2026-10-23
Date: Fri, 23 Oct 2026 19:20:22 +0000
Message-ID: <578002.patch.85cff5d0d74d@nixpkgs.nixlore.dev>
In-Reply-To: <578002@nixpkgs.nixlore.dev>
References: <578002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578002/commits/85cff5d0d74d768c5e37536656eec662bcd2bb7a
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brings the git abbreviations added upstream in nushell/nu_scripts#1298,
the fix that lets them merge with user-defined abbreviations (#1296) and
the `gcsm` alias fix (#1297), the move to 0-indexed `split column` names
in completions and modules (#1294, #1295), and assorted completion and
prompt fixes.

Full changelog: https://github.com/nushell/nu_scripts/compare/3ffc5aa43194bb4d5295dec9fbf0a18b3a2dddfc...ce434708a3d55a2ee0112330a191dec83a35d617

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/nu/nu_scripts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
index c03968d36902..36241383b619 100644
--- a/pkgs/by-name/nu/nu_scripts/package.nix
+++ b/pkgs/by-name/nu/nu_scripts/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "nu_scripts";
-  version = "0-unstable-2026-10-02";
+  version = "0-unstable-2026-10-23";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nu_scripts";
-    rev = "3ffc5aa43194bb4d5295dec9fbf0a18b3a2dddfc";
-    hash = "sha256-/6nbTNfpkNRUJcXnQKw9yrm3UAvgfUoyKbNRUkQAfPY=";
+    rev = "ce434708a3d55a2ee0112330a191dec83a35d617";
+    hash = "sha256-uFddCJp620/9cKDvm6okTke5KSs6VwgduGuk1THNksA=";
   };
 
   nativeBuildInputs = [ installAgentSkills ];
