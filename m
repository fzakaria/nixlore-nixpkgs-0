From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] atmos: add nevivurn to maintainers
Date: Sat, 01 Aug 2026 20:07:49 +0000
Message-ID: <548184.patch.336937d4b6a0@nixpkgs.nixlore.dev>
In-Reply-To: <548184@nixpkgs.nixlore.dev>
References: <548184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548184/commits/336937d4b6a007bb586e6efeec16c1d412c9c8a3
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atmos/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
index b0e4476e3a84..63d6d0d8afc9 100644
--- a/pkgs/by-name/at/atmos/package.nix
+++ b/pkgs/by-name/at/atmos/package.nix
@@ -49,5 +49,6 @@ buildGoModule (finalAttrs: {
     description = "Universal Tool for DevOps and Cloud Automation (works with terraform, helm, helmfile, etc)";
     mainProgram = "atmos";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nevivurn ];
   };
 })
