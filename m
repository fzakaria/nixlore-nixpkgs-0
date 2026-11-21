From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wayland-scanner: enable structuredAttrs
Date: Sat, 21 Nov 2026 14:41:05 +0000
Message-ID: <591344.patch.f149ac8f6cc7@nixpkgs.nixlore.dev>
In-Reply-To: <591344@nixpkgs.nixlore.dev>
References: <591344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591344/commits/f149ac8f6cc7ccce456575603badbc334ef01b93
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland-scanner/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wayland-scanner/package.nix b/pkgs/by-name/wa/wayland-scanner/package.nix
index 0cf5c41eb85c..00c7babbeb7f 100644
--- a/pkgs/by-name/wa/wayland-scanner/package.nix
+++ b/pkgs/by-name/wa/wayland-scanner/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     inherit (wayland.meta) homepage license maintainers;
     mainProgram = "wayland-scanner";
