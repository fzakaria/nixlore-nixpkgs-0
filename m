From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroscope: pyroscope-1.18.1 -> weekly-f164-0807cd884
Date: Thu, 05 Feb 2026 23:26:06 +0000
Message-ID: <487463.patch.b5b24bb45792@nixpkgs.nixlore.dev>
In-Reply-To: <487463@nixpkgs.nixlore.dev>
References: <487463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487463/commits/b5b24bb45792709492826bce2dac5859ce36b058
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyroscope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
index 181ff06ec0b9..10c32444c2b8 100644
--- a/pkgs/by-name/py/pyroscope/package.nix
+++ b/pkgs/by-name/py/pyroscope/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "pyroscope";
-  version = "pyroscope-1.18.1";
+  version = "weekly-f164-0807cd884";
 
   src = fetchFromGitHub {
     owner = "grafana";
