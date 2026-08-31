From: "Ye Thatoe Kyaw" <thatoe@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: add missing pn/pnx bin aliases
Date: Mon, 31 Aug 2026 17:07:03 +0000
Message-ID: <558475.patch.ca6142471001@nixpkgs.nixlore.dev>
In-Reply-To: <558475@nixpkgs.nixlore.dev>
References: <558475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558475/commits/ca61424710017ab04b0fcc828bb88884e501f3b6
X-GitHub-Login: ykyaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index 9de5e0ab6bef..5958e8787fe0 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -65,6 +65,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       cp -R . $out/libexec/pnpm
       ln -s $out/libexec/pnpm/bin/pnpm.${ext} $out/bin/pnpm
       ln -s $out/libexec/pnpm/bin/pnpx.${ext} $out/bin/pnpx
+      ln -s pnpm $out/bin/pn
+      ln -s pnpx $out/bin/pnx
 
       runHook postInstall
     '';
