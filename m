From: "jolheiser" <git@jolheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woodpecker-server: add sqlite tag
Date: Tue, 08 Dec 2026 16:20:55 +0000
Message-ID: <599473.patch.0901c0d8ef20@nixpkgs.nixlore.dev>
In-Reply-To: <599473@nixpkgs.nixlore.dev>
References: <599473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599473/commits/0901c0d8ef20f02f6a35bad2b8a707e71e16c57b
X-GitHub-Login: jolheiser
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
