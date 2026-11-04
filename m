From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-container-toolkit: enable structuredAttrs
Date: Wed, 04 Nov 2026 09:12:32 +0000
Message-ID: <583114.patch.e93110c0732b@nixpkgs.nixlore.dev>
In-Reply-To: <583114@nixpkgs.nixlore.dev>
References: <583114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583114/commits/e93110c0732b7ab6828cc15fdb8908556a0a6ac5
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-container-toolkit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index 0a7b21c9e310..31fd6613b686 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -14,6 +14,8 @@ buildGoModule (finalAttrs: {
   pname = "nvidia-container-toolkit";
   version = "1.20.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvidia-container-toolkit";
