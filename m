From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-grafana: 2.1.1 -> 2.2.0
Date: Tue, 10 Nov 2026 14:07:24 +0000
Message-ID: <586106.patch.27464fa529c2@nixpkgs.nixlore.dev>
In-Reply-To: <586106@nixpkgs.nixlore.dev>
References: <586106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586106/commits/27464fa529c253e7b1587ce660f3ed6b560fb250
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-grafana/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
index 9cf6b79acdbe..126c6694093c 100644
--- a/pkgs/by-name/mc/mcp-grafana/package.nix
+++ b/pkgs/by-name/mc/mcp-grafana/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mcp-grafana";
-  version = "2.1.1";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "mcp-grafana";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tONckClFMZxq84h+brFiznN3V3yf4EJW7ry4XZxJSqI=";
+    hash = "sha256-0JwhO/CUewthPk5eAKOvQeweJFQ1A3zHIz8Wv8F/7vw=";
   };
 
-  vendorHash = "sha256-vmXj/ocSBi3BzCvYt1hjMAnObZtDPkkiKZ6LW0MqDfI=";
+  vendorHash = "sha256-szMCIObafZ0HpNuDbFTz5VhLk2DBx3vEm/UdLJU77v8=";
 
   subPackages = [ "cmd/mcp-grafana" ];
 
