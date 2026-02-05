From: "jolheiser" <git@jolheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] woodpecker-server: add sqlite tag
Date: Thu, 05 Feb 2026 16:51:51 +0000
Message-ID: <487343.patch.0901c0d8ef20@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/0901c0d8ef20f02f6a35bad2b8a707e71e16c57b
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: jolheiser <git@jolheiser.com>
---
 .../tools/continuous-integration/woodpecker/server.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/server.nix b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
index 6cdea0d7de64..d109b4a2e1f2 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/server.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
@@ -17,6 +17,8 @@ buildGo127Module (finalAttrs: {
 
   subPackages = "cmd/server";
 
+  tags = [ "sqlite" ];
+
   env.CGO_ENABLED = 1;
 
   postPatch = ''
