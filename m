From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildah-unwrapped: enable structuredAttrs
Date: Thu, 29 Oct 2026 23:22:31 +0000
Message-ID: <580721.patch.702396e9025a@nixpkgs.nixlore.dev>
In-Reply-To: <580721@nixpkgs.nixlore.dev>
References: <580721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580721/commits/702396e9025a10144a2c54d3331e020be70b11a2
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildah-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bu/buildah-unwrapped/package.nix b/pkgs/by-name/bu/buildah-unwrapped/package.nix
index 3fdbec6fd434..3f16978b66da 100644
--- a/pkgs/by-name/bu/buildah-unwrapped/package.nix
+++ b/pkgs/by-name/bu/buildah-unwrapped/package.nix
@@ -20,6 +20,8 @@ buildGoModule (finalAttrs: {
   pname = "buildah";
   version = "1.46.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "podman-container-tools";
     repo = "buildah";
