From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whichllm: 0.6.8 -> 0.6.9
Date: Sat, 28 Nov 2026 23:52:12 +0000
Message-ID: <594792.patch.d7a3660099b0@nixpkgs.nixlore.dev>
In-Reply-To: <594792@nixpkgs.nixlore.dev>
References: <594792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594792/commits/d7a3660099b01ea3b659ba900679de12ac3635f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whichllm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
index 1c182d43c9a5..1c80412b1142 100644
--- a/pkgs/by-name/wh/whichllm/package.nix
+++ b/pkgs/by-name/wh/whichllm/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whichllm";
-  version = "0.6.8";
+  version = "0.6.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Andyyyy64";
     repo = "whichllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-20LDx1TcReqD6EqxKiZ4JHHbZV5ozL3mX/oT0YLw6GI=";
+    hash = "sha256-aCIFHaSVLNfP0q1A2sWlHO/k2Z7+s2iaG0SaEPjzldw=";
   };
 
   build-system = with python3Packages; [ hatchling ];
