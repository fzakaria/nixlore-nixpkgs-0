From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker_25: bump docker-containerd version
Date: Thu, 03 Dec 2026 17:03:43 +0000
Message-ID: <597114.patch.b6fb7383682b@nixpkgs.nixlore.dev>
In-Reply-To: <597114@nixpkgs.nixlore.dev>
References: <597114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597114/commits/b6fb7383682bafaa453a181a7608675d0914a9e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patches a build failure caused by an unknown reference to an
assembly symbol on aarch64-linux.

Signed-off-by: airone01 <airone01@proton.me>
(cherry picked from commit cc6d5f8d687d7f9e079ddfd61397a12c43e8b90a)
---
 pkgs/applications/virtualization/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index e760ad9f6330..b6fee7c7c6f9 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -428,8 +428,8 @@ in
       mobyHash = "sha256-St5yLoxo8QUTu7PjNcblS/EzZm98T189RPl1y+pAyHA=";
       runcRev = "v1.2.5";
       runcHash = "sha256-J/QmOZxYnMPpzm87HhPTkYdt+fN+yeSUu2sv6aUeTY4=";
-      containerdRev = "v1.7.27";
-      containerdHash = "sha256-H94EHnfW2Z59KcHcbfJn+BipyZiNUvHe50G5EXbrIps=";
+      containerdRev = "v1.7.36";
+      containerdHash = "sha256-nV3mkZ59Zm59XgEWL7U1B2fPdvNB51TGgvcrVMdQNuI";
       tiniRev = "369448a167e8b3da4ca5bca0b3307500c3371828";
       tiniHash = "sha256-jCBNfoJAjmcTJBx08kHs+FmbaU82CbQcf0IVjd56Nuw=";
     };
