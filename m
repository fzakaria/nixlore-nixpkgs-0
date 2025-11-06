From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] _64gram: 1.1.82 -> 1.1.83
Date: Thu, 06 Nov 2025 07:39:08 +0000
Message-ID: <459064.patch.da163a47547c@nixpkgs.nixlore.dev>
In-Reply-To: <459064@nixpkgs.nixlore.dev>
References: <459064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459064/commits/da163a47547c656e6951a11cc4fc6e015a0bd9e5
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_6/_64gram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index 092a6eabd684..4f1b81d0463b 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -15,13 +15,13 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.1.82";
+    version = "1.1.83";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-Jul9gKhoazNMicdkZerzAPpsuO+MSvtqr6ZzaALTeJ0=";
+      hash = "sha256-gx+JKmf0bVgVCoIsI6dyAL9aELJm9oJD68cEBjfkI+A=";
       fetchSubmodules = true;
     };
 
