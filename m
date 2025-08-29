From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] moarvm: 2025.06 -> 2025.08
Date: Fri, 29 Aug 2025 04:28:02 +0000
Message-ID: <438120.patch.924090131098@nixpkgs.nixlore.dev>
In-Reply-To: <438120@nixpkgs.nixlore.dev>
References: <438120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438120/commits/92409013109870cd2964c4c027ba46acc5ae66e7
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/moarvm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/moarvm.nix b/pkgs/development/interpreters/rakudo/moarvm.nix
index 6b717dac07e4..edf3d153d783 100644
--- a/pkgs/development/interpreters/rakudo/moarvm.nix
+++ b/pkgs/development/interpreters/rakudo/moarvm.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "moarvm";
-  version = "2025.06";
+  version = "2025.08";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "MoarVM";
     repo = "MoarVM";
     tag = finalAttrs.version;
-    hash = "sha256-QtJ8cLAbsFJ26wkfQCbIMVU1ArWlAXjsQ/RJbQ0wRNo=";
+    hash = "sha256-e7X2Mqe63+kGSWRY3UesfOXe6Pf4uNd5WcDIpluAR3A=";
     fetchSubmodules = true;
   };
 
