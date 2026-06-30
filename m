From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nnaudio: 0.3.4 -> 0.2.6
Date: Tue, 30 Jun 2026 00:49:00 +0000
Message-ID: <536855.patch.8af7a263a5ab@nixpkgs.nixlore.dev>
In-Reply-To: <536855@nixpkgs.nixlore.dev>
References: <536855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536855/commits/8af7a263a5abfa9adc8c2ce3b066696d5839d6a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nnaudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nnaudio/default.nix b/pkgs/development/python-modules/nnaudio/default.nix
index 3d54bcdf3d40..b32db406118a 100644
--- a/pkgs/development/python-modules/nnaudio/default.nix
+++ b/pkgs/development/python-modules/nnaudio/default.nix
@@ -24,7 +24,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "nnaudio";
-  version = "0.3.4";
+  version = "0.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
