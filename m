From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubevela: 1.11.0 -> 1.11.1
Date: Mon, 16 Nov 2026 20:06:54 +0000
Message-ID: <589152.patch.eb783dc24b52@nixpkgs.nixlore.dev>
In-Reply-To: <589152@nixpkgs.nixlore.dev>
References: <589152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589152/commits/eb783dc24b523ae4acf4116706cfad1e4b255c9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubevela/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubevela/package.nix b/pkgs/by-name/ku/kubevela/package.nix
index 3a6cdd201c0f..f7a1df718e8a 100644
--- a/pkgs/by-name/ku/kubevela/package.nix
+++ b/pkgs/by-name/ku/kubevela/package.nix
@@ -14,16 +14,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "kubevela";
-  version = "1.11.0";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     owner = "kubevela";
     repo = "kubevela";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IyCXAD+GSd5epFRTZrrrNwATDFKndyfuGRCCOxUBAhc=";
+    hash = "sha256-L9hrNVgK8n/Ctqan6UeQLlQ/xmhI407WK6b1qeoVX/g=";
   };
 
-  vendorHash = "sha256-XRRef5M918GqVYavUcd2zxyXZ7Z+ZRopYL3aJkIhPUk=";
+  vendorHash = "sha256-SLi/sLYzdzWoEyqgwEneEQ2i7c9BbWKH7lU5Ha/OQB4=";
 
   ldflags = [
     "-s"
