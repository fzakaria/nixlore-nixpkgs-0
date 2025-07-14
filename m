From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidocr-onnxruntime: 2.1.0 -> 3.3.0
Date: Mon, 14 Jul 2025 16:24:15 +0000
Message-ID: <425136.patch.4ed365822e68@nixpkgs.nixlore.dev>
In-Reply-To: <425136@nixpkgs.nixlore.dev>
References: <425136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425136/commits/4ed365822e6811c984e4258beddc55ed593c7ecf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rapidocr-onnxruntime/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
index e0af42135d96..684bc8e85f50 100644
--- a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
+++ b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
@@ -21,13 +21,13 @@
   requests,
 }:
 let
-  version = "2.1.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "RapidAI";
     repo = "RapidOCR";
     tag = "v${version}";
-    hash = "sha256-4R2rOCfnhElII0+a5hnvbn+kKQLEtH1jBvfFdxpLEBk=";
+    hash = "sha256-C06olvOFIhZUbaJX4R7rhVRgS7VAXJhGjC1byDV1kZw=";
   };
 
   models =
