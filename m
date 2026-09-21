From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-fast-build: add GaetanLepage to maintainers
Date: Mon, 21 Sep 2026 11:24:17 +0000
Message-ID: <565507.patch.c8f8c111151f@nixpkgs.nixlore.dev>
In-Reply-To: <565507@nixpkgs.nixlore.dev>
References: <565507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565507/commits/c8f8c111151feb57dca80e08bb0b6847fa339b50
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-fast-build/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nix-fast-build/package.nix b/pkgs/by-name/ni/nix-fast-build/package.nix
index 6bcee067c670..58e3db685e2c 100644
--- a/pkgs/by-name/ni/nix-fast-build/package.nix
+++ b/pkgs/by-name/ni/nix-fast-build/package.nix
@@ -58,6 +58,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/Mic92/nix-fast-build/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      GaetanLepage
       getchoo
       mic92
     ];
