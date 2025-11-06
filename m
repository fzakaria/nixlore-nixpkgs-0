From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: 28.5.1 -> 29.1.1
Date: Thu, 06 Nov 2025 01:01:35 +0000
Message-ID: <458995.patch.2d1b228b2add@nixpkgs.nixlore.dev>
In-Reply-To: <458995@nixpkgs.nixlore.dev>
References: <458995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458995/commits/2d1b228b2adde8312612fef32ce4aa466bdb4ec5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 8f46a0930a58..199655003319 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -409,12 +409,12 @@ in
 
   docker_28 =
     let
-      version = "28.5.1";
+      version = "29.1.1";
     in
     callPackage dockerGen {
       inherit version;
       cliRev = "v${version}";
-      cliHash = "sha256-iT5FLzX8Pg07V0Uo+07gy3ChP/WgLTPs/vtxnFVmCG8=";
+      cliHash = "sha256-g5Q9x1ACzKhzEt8B+DAYTo21e6FG9s5SFHGYVDQBaVQ=";
       mobyRev = "v${version}";
       mobyHash = "sha256-IlkEK4UeQjZsojbahzLy/rP3WqJUWXG9nthmBSEj10M=";
       runcRev = "v1.3.0";
