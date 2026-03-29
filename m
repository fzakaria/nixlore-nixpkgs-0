From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lexbor: 2.6.0-unstable-2025-11-24 -> 2.7.0
Date: Sun, 29 Mar 2026 18:11:25 +0000
Message-ID: <504769.patch.54ab0f88d61a@nixpkgs.nixlore.dev>
In-Reply-To: <504769@nixpkgs.nixlore.dev>
References: <504769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504769/commits/54ab0f88d61afb9227937ca494e6d87e164cf4fd
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lexbor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lexbor/package.nix b/pkgs/by-name/le/lexbor/package.nix
index ff67447363f2..6c9bd4ec4d35 100644
--- a/pkgs/by-name/le/lexbor/package.nix
+++ b/pkgs/by-name/le/lexbor/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lexbor";
-  version = "2.6.0-unstable-2025-11-24";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "lexbor";
     repo = "lexbor";
-    rev = "7d726f1bed2f489e79751496c584304e6859ee1b";
-    hash = "sha256-vLP/YJWu1Z2kiT0sFLcMPjzMJHJe457oyPTIsxafTfc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MFwsXMiqKnkHRQkNrl34UDFfRQq1Q5gOYfsE56ZgWwY=";
   };
 
   nativeBuildInputs = [
