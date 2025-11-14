From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rerun: add GaetanLepage to maintainers
Date: Fri, 14 Nov 2025 10:08:06 +0000
Message-ID: <461527.patch.418b860c037e@nixpkgs.nixlore.dev>
In-Reply-To: <461527@nixpkgs.nixlore.dev>
References: <461527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461527/commits/418b860c037e2aae81ce84ab8dbae7ca235b9ee4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rerun/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index a05cb4b2edd2..91c336fc7d3c 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -205,6 +205,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     maintainers = with lib.maintainers; [
+      GaetanLepage
       SomeoneSerge
     ];
     mainProgram = "rerun";
