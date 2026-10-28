From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rootlesskit: enable structuredAttrs
Date: Wed, 28 Oct 2026 18:42:57 +0000
Message-ID: <580189.patch.b3ed554f5661@nixpkgs.nixlore.dev>
In-Reply-To: <580189@nixpkgs.nixlore.dev>
References: <580189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580189/commits/b3ed554f566116867aadf1273164334c025b2290
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rootlesskit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ro/rootlesskit/package.nix b/pkgs/by-name/ro/rootlesskit/package.nix
index c252c68c6bf8..83a4f3d20d4f 100644
--- a/pkgs/by-name/ro/rootlesskit/package.nix
+++ b/pkgs/by-name/ro/rootlesskit/package.nix
@@ -10,6 +10,8 @@ buildGoModule (finalAttrs: {
   pname = "rootlesskit";
   version = "2.3.6";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "rootless-containers";
     repo = "rootlesskit";
