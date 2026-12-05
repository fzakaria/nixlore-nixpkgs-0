From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube-bench: enable structuredAttrs
Date: Sat, 05 Dec 2026 17:08:34 +0000
Message-ID: <598027.patch.6d19c5d7abce@nixpkgs.nixlore.dev>
In-Reply-To: <598027@nixpkgs.nixlore.dev>
References: <598027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598027/commits/6d19c5d7abce510052eb82e90f7b7974a9a62e35
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kube-bench/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ku/kube-bench/package.nix b/pkgs/by-name/ku/kube-bench/package.nix
index 6872f53aa0f6..c5ed47485242 100644
--- a/pkgs/by-name/ku/kube-bench/package.nix
+++ b/pkgs/by-name/ku/kube-bench/package.nix
@@ -45,6 +45,8 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgramArg = "version";
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/aquasecurity/kube-bench";
     changelog = "https://github.com/aquasecurity/kube-bench/releases/tag/v${finalAttrs.version}";
