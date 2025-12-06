From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] usbmuxd2: update src.hash
Date: Sat, 06 Dec 2025 01:01:16 +0000
Message-ID: <468283.patch.0c204a006f4c@nixpkgs.nixlore.dev>
In-Reply-To: <468283@nixpkgs.nixlore.dev>
References: <468283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468283/commits/0c204a006f4c6ce806badaae98123fde17ed2217
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbmuxd2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/us/usbmuxd2/package.nix b/pkgs/by-name/us/usbmuxd2/package.nix
index be7fb1cc6fcf..c255fe074394 100644
--- a/pkgs/by-name/us/usbmuxd2/package.nix
+++ b/pkgs/by-name/us/usbmuxd2/package.nix
@@ -19,7 +19,7 @@ clangStdenv.mkDerivation {
     owner = "tihmstar";
     repo = "usbmuxd2";
     rev = "2ce399ddbacb110bd5a83a6b8232d42c9a9b6e84";
-    hash = "sha256-UVLLE73XuWTgGlpTMxUDykFmiBDqz6NCRO2rpRAYfow=";
+    hash = "sha256-u7qRKH5y+Q1HnnumjVm3Ce4SlT3YaEVSPUXYOAiFBes=";
     # Leave DotGit so that autoconfigure can read version from git tags
     leaveDotGit = true;
   };
