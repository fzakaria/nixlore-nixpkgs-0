From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hurl: add defelo to maintainers
Date: Tue, 04 Nov 2025 16:03:32 +0000
Message-ID: <458514.patch.7eb110755b69@nixpkgs.nixlore.dev>
In-Reply-To: <458514@nixpkgs.nixlore.dev>
References: <458514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458514/commits/7eb110755b69ae6abe0dafdd81c275e25af2ce10
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hurl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hu/hurl/package.nix b/pkgs/by-name/hu/hurl/package.nix
index 9c3c9a701f9d..cd2a3c0c6de4 100644
--- a/pkgs/by-name/hu/hurl/package.nix
+++ b/pkgs/by-name/hu/hurl/package.nix
@@ -61,6 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/Orange-OpenSource/hurl/blob/${finalAttrs.version}/CHANGELOG.md";
     maintainers = with lib.maintainers; [
       eonpatapon
+      defelo
     ];
     license = lib.licenses.asl20;
     mainProgram = "hurl";
