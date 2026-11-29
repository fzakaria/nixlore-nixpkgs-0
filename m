From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unfold: 1.0.4 -> 1.0.5
Date: Sun, 29 Nov 2026 13:28:22 +0000
Message-ID: <595035.patch.241c3fab441c@nixpkgs.nixlore.dev>
In-Reply-To: <595035@nixpkgs.nixlore.dev>
References: <595035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595035/commits/241c3fab441cb6cb91fd9d920635d052e0275691
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unfold/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unfold/package.nix b/pkgs/by-name/un/unfold/package.nix
index 1b7b20ad08a0..5a80e331b362 100644
--- a/pkgs/by-name/un/unfold/package.nix
+++ b/pkgs/by-name/un/unfold/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unfold";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "unfold";
     tag = finalAttrs.version;
-    hash = "sha256-IxlLMShhIICQvMEmCaFOl/v6zHJLTjtsSsiNyyyMe0o=";
+    hash = "sha256-f8NRlra52qp0+Qm6BEt++p2OyYt8Aw70r4HlZl2+O8I=";
   };
 
   strictDeps = true;
