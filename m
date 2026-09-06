From: "Robert Schaffar-Taurok" <robert@projektbuero.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogcli: 0.38.1 -> 0.39.1
Date: Sun, 06 Sep 2026 07:41:06 +0000
Message-ID: <560455.patch.a326e1f6e102@nixpkgs.nixlore.dev>
In-Reply-To: <560455@nixpkgs.nixlore.dev>
References: <560455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560455/commits/a326e1f6e1024717395d20835c9fb03cdf895676
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff (v0.38.1 -> v0.39.1): https://github.com/openclaw/gogcli/compare/324f656a4949c3adbf8e1f18066d3965757ed9db...6895139ab1b46c2f0548d0244c345ef5f68663b1

Changelog: https://github.com/openclaw/gogcli/blob/6895139ab1b46c2f0548d0244c345ef5f68663b1/CHANGELOG.md#0391---2026-09-05

Assisted-by: pi (openai-codex/gpt-5.6-sol)
---
 pkgs/by-name/go/gogcli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
index 9ef4b842ba9a..5d2576dedf45 100644
--- a/pkgs/by-name/go/gogcli/package.nix
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gogcli";
-  version = "0.38.1";
+  version = "0.39.1";
 
   src = fetchFromGitHub {
     owner = "openclaw";
     repo = "gogcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AaChyDvbMnPkWkBCnpISQm8U2WjXvwBSCfuN6fuIHaY=";
+    hash = "sha256-217KA+gLC4FwtY+UnV4o6pp4/ZMUfib6jcTtUe7Sjpg=";
   };
 
-  vendorHash = "sha256-+Nbuwok3dY/82gUDKeGgrC0F1ZqXSW8IpV6Q1yzIPvo=";
+  vendorHash = "sha256-GUOGvz6eDApnYxaALAVbHTpqzvIKys+fSpLcrpr2N70=";
 
   subPackages = [ "cmd/gog" ];
 
