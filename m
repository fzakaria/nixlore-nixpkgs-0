From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-grafana: 2.2.0 -> 2.3.0
Date: Sun, 22 Nov 2026 21:50:24 +0000
Message-ID: <591870.patch.f432b9e93ba7@nixpkgs.nixlore.dev>
In-Reply-To: <591870@nixpkgs.nixlore.dev>
References: <591870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591870/commits/f432b9e93ba734884f1e450e5b0ac97a10bfebf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-grafana/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
index 126c6694093c..f5f301c903a5 100644
--- a/pkgs/by-name/mc/mcp-grafana/package.nix
+++ b/pkgs/by-name/mc/mcp-grafana/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mcp-grafana";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "mcp-grafana";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0JwhO/CUewthPk5eAKOvQeweJFQ1A3zHIz8Wv8F/7vw=";
+    hash = "sha256-T2/mFqlJFPc0eh3bhPMD87OYBYGLLBqzpZlxf6Rl6uo=";
   };
 
-  vendorHash = "sha256-szMCIObafZ0HpNuDbFTz5VhLk2DBx3vEm/UdLJU77v8=";
+  vendorHash = "sha256-f11QYSBm6+2+hcHGoPIvV8xKsTFryQ+ecPJdS1ZxTsY=";
 
   subPackages = [ "cmd/mcp-grafana" ];
 
