From: "Cole" <65095161+zeusec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvidia-container-toolkit: add zeusec as maintainer
Date: Mon, 29 Jun 2026 15:56:23 +0000
Message-ID: <536712.patch.4c69de3ac3f9@nixpkgs.nixlore.dev>
In-Reply-To: <536712@nixpkgs.nixlore.dev>
References: <536712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536712/commits/4c69de3ac3f946d87586a079cccb366a737978c8
X-GitHub-Login: zeusec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-container-toolkit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index 395084b81afa..fc11d62e6d6c 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -94,6 +94,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       cpcloud
       christoph-heiss
+      zeusec
     ];
   };
 })
