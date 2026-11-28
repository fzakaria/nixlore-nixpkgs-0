From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] augustus-go: 0.14.38 -> 0.14.57
Date: Sat, 28 Nov 2026 00:34:59 +0000
Message-ID: <594404.patch.189ec60b4fe0@nixpkgs.nixlore.dev>
In-Reply-To: <594404@nixpkgs.nixlore.dev>
References: <594404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594404/commits/189ec60b4fe0c0f63a95cdd1b3a5f9394f78fbf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/augustus-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/augustus-go/package.nix b/pkgs/by-name/au/augustus-go/package.nix
index 842a0fd3d7f8..5a668a83164f 100644
--- a/pkgs/by-name/au/augustus-go/package.nix
+++ b/pkgs/by-name/au/augustus-go/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "augustus-go";
-  version = "0.14.38";
+  version = "0.14.57";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "augustus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OqPyeCXM980ZwF7pSmyAkWbq9yWO3VnOEJ+FKwTS7Yk=";
+    hash = "sha256-8U1j2sw+CVibYJwE8w9cI3P7x5YCWwpdIrDI3Hskxko=";
   };
 
-  vendorHash = "sha256-QjO2nzqmE+P20kRea+mHEHTtt6anRdAo8R4go6Kawfc=";
+  vendorHash = "sha256-kbNNUx8WBe61WtnTMmKmGmAI/DUOIh+ZfMYNN4D4aHU=";
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
