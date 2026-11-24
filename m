From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.visualjj.visualjj: 0.36.3 -> 0.37.3
Date: Tue, 24 Nov 2026 14:13:15 +0000
Message-ID: <592586.patch.bbb28dcea65e@nixpkgs.nixlore.dev>
In-Reply-To: <592586@nixpkgs.nixlore.dev>
References: <592586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592586/commits/bbb28dcea65e9db422eb8e718e30e644d28ed429
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/visualjj.visualjj/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix b/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
index 5695856db862..2548b0dc809d 100644
--- a/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
@@ -13,22 +13,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-ANvVWsFs2lyIc07qKS9HzBBeFBAv3JlHiD7mskjpM/M=";
+          hash = "sha256-9R3JR4IZF2MYwOshepbdTRjycmXeFKlD6AnTmFS1lxc=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-gKZUkawmiM3wk2kh1QIfHBQ22IDUKkPb8kn5KBHsC5U=";
+          hash = "sha256-BSsXaakM/SmeujiBL5ZZ9QrAYdw4R0ldEa5emHMEPq4=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-ajH0GqoLtiWlgVsf8nm6CU9C7d6Enri/mKYU2wOlfPc=";
+          hash = "sha256-wRUBX4Nhfr8fX094gS/CX8T9uP90g2td77DjcUE9EWw=";
         };
       };
     in
     {
       name = "visualjj";
       publisher = "visualjj";
-      version = "0.36.3";
+      version = "0.37.3";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
