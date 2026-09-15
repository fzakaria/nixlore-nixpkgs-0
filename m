From: "Robert Schaffar-Taurok" <robert@projektbuero.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogcli: 0.38.1 -> 0.40.0
Date: Tue, 15 Sep 2026 09:53:53 +0000
Message-ID: <563531.patch.978045e1fc87@nixpkgs.nixlore.dev>
In-Reply-To: <563531@nixpkgs.nixlore.dev>
References: <563531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563531/commits/978045e1fc876305bbeadaf7068588f3090312c6
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openclaw/gogcli/compare/324f656a4949c3adbf8e1f18066d3965757ed9db...a3065f53c38f31ae1c7e0edfcb5923652ee08d03

Changelog:
- 0.40.0: https://github.com/openclaw/gogcli/blob/a3065f53c38f31ae1c7e0edfcb5923652ee08d03/CHANGELOG.md#0400---2026-09-11
- 0.39.1: https://github.com/openclaw/gogcli/blob/6895139ab1b46c2f0548d0244c345ef5f68663b1/CHANGELOG.md#0391---2026-09-05
- 0.39.0: https://github.com/openclaw/gogcli/blob/b058dbbaeb4437f506656cb13493717906d3ec4e/CHANGELOG.md#0390---2026-09-03

Assisted-by: pi (openai-codex/gpt-5.6-sol)
---
 pkgs/by-name/go/gogcli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
index 9ef4b842ba9a..e0e1ff914845 100644
--- a/pkgs/by-name/go/gogcli/package.nix
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gogcli";
-  version = "0.38.1";
+  version = "0.40.0";
 
   src = fetchFromGitHub {
     owner = "openclaw";
     repo = "gogcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AaChyDvbMnPkWkBCnpISQm8U2WjXvwBSCfuN6fuIHaY=";
+    hash = "sha256-JAIN0MaQegHkg1zBsIYf2YIh3VyeFvQdvyXe9U9AZjg=";
   };
 
-  vendorHash = "sha256-+Nbuwok3dY/82gUDKeGgrC0F1ZqXSW8IpV6Q1yzIPvo=";
+  vendorHash = "sha256-6+/8FVPtrRdE1Hn/MkneZWUiOD/fnQkGYG/T/KD8Du8=";
 
   subPackages = [ "cmd/gog" ];
 
