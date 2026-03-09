From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparkle: 1.26.2 -> pre-release
Date: Mon, 09 Mar 2026 00:49:24 +0000
Message-ID: <498083.patch.5d190691ab63@nixpkgs.nixlore.dev>
In-Reply-To: <498083@nixpkgs.nixlore.dev>
References: <498083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498083/commits/5d190691ab63ec1647e8dec0c65f48f89364fda9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparkle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
index c95d5706a57d..3c6c9269dcb5 100644
--- a/pkgs/by-name/sp/sparkle/package.nix
+++ b/pkgs/by-name/sp/sparkle/package.nix
@@ -42,13 +42,13 @@ in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sparkle";
-  version = "1.26.2";
+  version = "pre-release";
 
   src = fetchFromGitHub {
     owner = "xishang0128";
     repo = "sparkle";
     tag = finalAttrs.version;
-    hash = "sha256-6/VdWVobiBjjggC215g/zZmVAx1EzGbPE6+xp6ekcJw=";
+    hash = "sha256-vWqWglkOvi/deAoub1wwiGUIIbbIxa34X8Fuh9wjIfg=";
   };
 
   pnpmDeps = fetchPnpmDeps {
