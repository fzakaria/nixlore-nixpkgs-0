From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.309 -> 2.1.310
Date: Sat, 24 Oct 2026 08:18:44 +0000
Message-ID: <578205.patch.808d1e2605b8@nixpkgs.nixlore.dev>
In-Reply-To: <578205@nixpkgs.nixlore.dev>
References: <578205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578205/commits/808d1e2605b8639536dbc66bbaf3a99d2d7eaad0
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index a6a082efafca..1cf230b4a97d 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-/SwwSte7/Hax5vb8InWnnyQZhvRsCqMwt0vvI9dOTdc=";
+          hash = "sha256-nTlTDEigZ7kpn/xe93nldzHTemy89YhejEs1FPkVauc=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-fqMiudjiZVA6DBhIe/B+FwYfB++e1l4OUaIriHI56kU=";
+          hash = "sha256-IX6CDTaKkEbpxHjU3gi5j35WKZGCRjrvk0mL3sjQ8pA=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-PXjVf7PPRrh9SzN86UGDJr9AWPyK8sXEukuha4/0gfA=";
+          hash = "sha256-yU0VaZcZ1G+gmfJwW6BeVpDNnvKFAmwM18TkpTVzPNs=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.309";
+      version = "2.1.310";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
