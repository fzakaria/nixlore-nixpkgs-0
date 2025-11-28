From: "ManUtopiK" <emmanuel.salomon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] feat: replace rev by tag as suggested
Date: Fri, 28 Nov 2025 22:25:52 +0000
Message-ID: <466081.patch.dbee94c36d52@nixpkgs.nixlore.dev>
In-Reply-To: <466081@nixpkgs.nixlore.dev>
References: <466081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466081/commits/dbee94c36d5291695f2966ff7735face51d0872a
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webcamize/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
index 74b97bed57d2..3e1af6aef853 100644
--- a/pkgs/by-name/we/webcamize/package.nix
+++ b/pkgs/by-name/we/webcamize/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "cowtoolz";
     repo = "webcamize";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rmATEcAcngCHidMFXNocrhP06LKNLEb+9jfFMGL4AKU=";
   };
 
