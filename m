From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.blinkstick: modernize
Date: Sat, 06 Jun 2026 13:04:31 +0000
Message-ID: <528791.patch.95dfba485c64@nixpkgs.nixlore.dev>
In-Reply-To: <528791@nixpkgs.nixlore.dev>
References: <528791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528791/commits/95dfba485c64c8a6e78b3b6adff5c8b3638c4d7b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blinkstick/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/blinkstick/default.nix b/pkgs/development/python-modules/blinkstick/default.nix
index 44f12a6d2fc1..96663e722797 100644
--- a/pkgs/development/python-modules/blinkstick/default.nix
+++ b/pkgs/development/python-modules/blinkstick/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage {
   version = "unstable-2023-05-04";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "arvydas";
     repo = "blinkstick-python";
