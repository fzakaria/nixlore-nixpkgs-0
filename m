From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nginxModules.aws-auth: mark as broken
Date: Sun, 02 Aug 2026 10:13:49 +0000
Message-ID: <548381.patch.259888675424@nixpkgs.nixlore.dev>
In-Reply-To: <548381@nixpkgs.nixlore.dev>
References: <548381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548381/commits/25988867542449ea009e00fc51553a2090b4c732
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/aws-auth/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/nginx/modules/aws-auth/package.nix b/pkgs/servers/http/nginx/modules/aws-auth/package.nix
index 5499a506a3b8..5de4483c87c4 100644
--- a/pkgs/servers/http/nginx/modules/aws-auth/package.nix
+++ b/pkgs/servers/http/nginx/modules/aws-auth/package.nix
@@ -20,5 +20,6 @@ mkNginxPlugin (finalAttrs: {
     homepage = "https://github.com/anomalizer/ngx_aws_auth";
     license = lib.licenses.bsd2;
     maintainers = [ ];
+    broken = true;
   };
 })
