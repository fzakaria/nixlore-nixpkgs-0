From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zm-py: 0.5.7 -> 0.5.10
Date: Mon, 02 Nov 2026 15:16:28 +0000
Message-ID: <582276.patch.0b3e93af9596@nixpkgs.nixlore.dev>
In-Reply-To: <582276@nixpkgs.nixlore.dev>
References: <582276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582276/commits/0b3e93af95963ba2257d6d15fa0133c6d7ff9256
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zm-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zm-py/default.nix b/pkgs/development/python-modules/zm-py/default.nix
index 36a1b281f775..9b6b86917df4 100644
--- a/pkgs/development/python-modules/zm-py/default.nix
+++ b/pkgs/development/python-modules/zm-py/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zm-py";
-  version = "0.5.7";
+  version = "0.5.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rohankapoorcom";
     repo = "zm-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TXYfZrsrBK10gWvPLM881mSAeeV2v2dQM7sAO/z8gsE=";
+    hash = "sha256-UBtXIakExxJjrOo5ZPNhZMv+1ViQ4+vqDpcHlGYuSbQ=";
   };
 
   build-system = [ poetry-core ];
