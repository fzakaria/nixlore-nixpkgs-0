From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchdarcs: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:30:53 +0000
Message-ID: <552767.patch.613b61d5820e@nixpkgs.nixlore.dev>
In-Reply-To: <552767@nixpkgs.nixlore.dev>
References: <552767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552767/commits/613b61d5820e18cd0d778ff8e29348ab2d996c4a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdarcs/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchdarcs/default.nix b/pkgs/build-support/fetchdarcs/default.nix
index d6a9093c76dc..1b4e61da0bca 100644
--- a/pkgs/build-support/fetchdarcs/default.nix
+++ b/pkgs/build-support/fetchdarcs/default.nix
@@ -27,6 +27,9 @@ lib.makeOverridable (
         darcs
       ];
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       inherit outputHash outputHashAlgo;
       outputHashMode = "recursive";
 
