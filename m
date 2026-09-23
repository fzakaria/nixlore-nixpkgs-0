From: "Byte Flavour" <synapse@byteflavour.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo-mcp: 3.0.1 -> 3.2.0
Date: Wed, 23 Sep 2026 13:05:14 +0000
Message-ID: <566187.patch.22ce5b10d52a@nixpkgs.nixlore.dev>
In-Reply-To: <566187@nixpkgs.nixlore.dev>
References: <566187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566187/commits/22ce5b10d52ab79e142c574fe5663c087a5f27b9
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.b4mad.industries/agentic-forges/forgejo-mcp/src/tag/v3.2.0/CHANGELOG.md

No breaking changes. 3.1.0 lets the issue tools take label names and
hardens the attachment uploads and the loopback transport binding;
3.2.0 adds an opt-in OAuth resource-server auth mode, package tools and
get_commit_statuses, plus cross-repo issue dependencies. The default
passthrough auth mode is unchanged.

Assisted-by: Claude Code (Claude Opus 5, claude-opus-5)
---
 pkgs/by-name/fo/forgejo-mcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
index dc0dd473817e..0449411efdb8 100644
--- a/pkgs/by-name/fo/forgejo-mcp/package.nix
+++ b/pkgs/by-name/fo/forgejo-mcp/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "forgejo-mcp";
-  version = "3.0.1";
+  version = "3.2.0";
 
   # Plain git fetch: upstream's Forgejo instance has source-archive
   # downloads disabled, so fetchFromForgejo (tarball-based) cannot be used.
   src = fetchgit {
     url = "https://git.b4mad.industries/agentic-forges/forgejo-mcp.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cq99Bj9I9oXM00fL9IBGq/EKj7Jv/fODffohR8APeik=";
+    hash = "sha256-dZ7k2c0abejHuwdRkXcOMKCnDeY193PYkIg0LVzbvII=";
   };
 
-  vendorHash = "sha256-Za1lwQQr+qeMIokRLSn2ywRg+5GxMS4KEg+99P1YHy0=";
+  vendorHash = "sha256-3RFWaohlUd6RpU531/DQH5wgVtjOi/Lh19Hyget7Bhw=";
 
   ldflags = [
     "-s"
