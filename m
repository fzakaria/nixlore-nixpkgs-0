From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotbot: 1.24.0 -> 1.24.1
Date: Fri, 20 Mar 2026 01:45:03 +0000
Message-ID: <501494.patch.f927c4ee06da@nixpkgs.nixlore.dev>
In-Reply-To: <501494@nixpkgs.nixlore.dev>
References: <501494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501494/commits/f927c4ee06dabf501a2594ac72917fb8a414963b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotbot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dotbot/package.nix b/pkgs/by-name/do/dotbot/package.nix
index 9bd826ea7481..88269d23f6f9 100644
--- a/pkgs/by-name/do/dotbot/package.nix
+++ b/pkgs/by-name/do/dotbot/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dotbot";
-  version = "1.24.0";
+  version = "1.24.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anishathalye";
     repo = "dotbot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HlCq9ek/419A+bgwtbRr45Q2RqPPv38QKSV+CwzihFc=";
+    hash = "sha256-EpIPuwV9Kx6XZHzq5Q/+jZDnOD728UXKJAaITv6KKHw=";
   };
 
   preCheck = ''
