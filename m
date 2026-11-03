From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] apptainer, singularity: remove unused runCommandLocal from <pkg>.override
Date: Tue, 03 Nov 2026 00:15:19 +0000
Message-ID: <582485.patch.4e967361eaef@nixpkgs.nixlore.dev>
In-Reply-To: <582485@nixpkgs.nixlore.dev>
References: <582485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582485/commits/4e967361eaef1f854005253bf5f9696b627a0977
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/singularity/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index f54947a7fb78..3cff64e4c14d 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -15,7 +15,6 @@
 {
   lib,
   buildGoModule,
-  runCommandLocal,
   replaceVars,
   # Native build inputs
   addDriverRunpath,
