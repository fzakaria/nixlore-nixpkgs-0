From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cri-o-unwrapped: enable structuredAttrs
Date: Fri, 30 Oct 2026 00:27:37 +0000
Message-ID: <580744.patch.564099488d06@nixpkgs.nixlore.dev>
In-Reply-To: <580744@nixpkgs.nixlore.dev>
References: <580744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580744/commits/564099488d06373a1e2d51e0057b1ee3d14e22e1
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cri-o-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cr/cri-o-unwrapped/package.nix b/pkgs/by-name/cr/cri-o-unwrapped/package.nix
index 4ddbd3caf3da..2380f72d3d24 100644
--- a/pkgs/by-name/cr/cri-o-unwrapped/package.nix
+++ b/pkgs/by-name/cr/cri-o-unwrapped/package.nix
@@ -19,6 +19,8 @@ buildGoModule (finalAttrs: {
   pname = "cri-o";
   version = "1.37.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "cri-o";
     repo = "cri-o";
