From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faketty: enable structuredAttrs
Date: Fri, 27 Nov 2026 23:55:25 +0000
Message-ID: <594397.patch.48b1f8c24a3e@nixpkgs.nixlore.dev>
In-Reply-To: <594397@nixpkgs.nixlore.dev>
References: <594397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594397/commits/48b1f8c24a3eb309f67ed76769c5ec2deaed278a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faketty/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fa/faketty/package.nix b/pkgs/by-name/fa/faketty/package.nix
index 57d35caab086..acef5883cdfe 100644
--- a/pkgs/by-name/fa/faketty/package.nix
+++ b/pkgs/by-name/fa/faketty/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "faketty";
   version = "1.0.21";
 
+  __structuredAttrs = true;
+
   src = fetchCrate {
     inherit (finalAttrs) pname version;
     hash = "sha256-IDikuswaa8QZovwoks31hrmsFDtcniiaIddSXrU5pjI=";
