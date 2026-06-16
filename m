From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ray: fix __structuredAttrs typo
Date: Tue, 16 Jun 2026 20:16:38 +0000
Message-ID: <532448.patch.734975319e0d@nixpkgs.nixlore.dev>
In-Reply-To: <532448@nixpkgs.nixlore.dev>
References: <532448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532448/commits/734975319e0d280eee5c60a4cfe9361c6c5db5d0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/ray/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index f8f25cb29745..96abdaa701ad 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -75,7 +75,8 @@ buildPythonPackage (finalAttrs: {
   pname = "ray";
   version = "2.55.1";
   format = "wheel";
-  __structuredAttres = true;
+
+  __structuredAttrs = true;
 
   disabled = pythonAtLeast "3.15";
 
