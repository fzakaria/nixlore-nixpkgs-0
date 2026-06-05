From: "phibkro" <71797726+phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.158 -> 2.1.165
Date: Fri, 05 Jun 2026 10:16:39 +0000
Message-ID: <528331.patch.f2dc20fff3df@nixpkgs.nixlore.dev>
In-Reply-To: <528331@nixpkgs.nixlore.dev>
References: <528331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528331/commits/f2dc20fff3df1e4701db845d3b6c0efd9cd33573
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sibling bump to claude-code itself; upstream's update script
(maintainers/scripts/update.nix) keeps the two in lockstep, and the
existing #527751 from r-ryantm also lacked this.

All 4 platform hashes refreshed; x86_64-linux verified locally via
nix-build, auto-patchelf clean.

h/t @oskarwires for catching this in #528331.

Assisted-by: Claude Opus 4.7 <noreply@anthropic.com>
---
 .../extensions/anthropic.claude-code/default.nix       | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index e5255aeb0f35..c511e3deabe2 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,26 +21,26 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-fiPj/rkwNevJC2bTjRBkuhwdI3Sqgj3xsQB1yp6KxEM=";
+          hash = "sha256-lcmlJIyWGh64rNffXUHe1AFNtyoAiZFAydZNdw2wyPs=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-NZy2I3cNZBM2oXUJ/mf56QW1edvcKu0HICAZq6VVF6U=";
+          hash = "sha256-19HXDpE+/fCkulEy2YvYXvcHVslAdereRydGWzVbmJ4=";
         };
         "x86_64-darwin" = {
           arch = "darwin-x64";
-          hash = "sha256-admTed1OpngSd2BY368AkOQGWnVLX7KM4icgx2uNJYE=";
+          hash = "sha256-qwdGiGaazt6nCRVii4pcdlDTBJhKrayqGbfevImCW6M=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-l39oH4LOgFrZ5598+YWvArIHrZHSz0NU9wOAMop7kNw=";
+          hash = "sha256-p6iEz6Rx6uybyU2K9GTfPSHtMoYultrg5iVqyGSWTA8=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.158";
+      version = "2.1.165";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
