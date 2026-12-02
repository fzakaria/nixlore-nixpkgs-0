From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-grafana: 2.3.0 -> 2.4.0
Date: Wed, 02 Dec 2026 17:14:42 +0000
Message-ID: <596713.patch.a964156e24ca@nixpkgs.nixlore.dev>
In-Reply-To: <596713@nixpkgs.nixlore.dev>
References: <596713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596713/commits/a964156e24cae7e5b2809ed4f4722fdeb3e761a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-grafana/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
index f5f301c903a5..0b911654bfab 100644
--- a/pkgs/by-name/mc/mcp-grafana/package.nix
+++ b/pkgs/by-name/mc/mcp-grafana/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mcp-grafana";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "mcp-grafana";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T2/mFqlJFPc0eh3bhPMD87OYBYGLLBqzpZlxf6Rl6uo=";
+    hash = "sha256-Tz2BPBTaglVvmcpcVR2mC8mlh/68x6SDQ32K2FvEdKw=";
   };
 
-  vendorHash = "sha256-f11QYSBm6+2+hcHGoPIvV8xKsTFryQ+ecPJdS1ZxTsY=";
+  vendorHash = "sha256-vdEHq742g4IkpIKqRNainCdRop4l60F5qdxQ9JFy1Cw=";
 
   subPackages = [ "cmd/mcp-grafana" ];
 
