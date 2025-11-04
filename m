From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse, clickhouse-lts: remove inactive maintainers
Date: Tue, 04 Nov 2025 01:22:06 +0000
Message-ID: <458306.patch.16c1982f9a17@nixpkgs.nixlore.dev>
In-Reply-To: <458306@nixpkgs.nixlore.dev>
References: <458306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458306/commits/16c1982f9a17dabd24211f0a9175fc7490d01b7e
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/generic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index 53ad8758f507..50268dd4be0f 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -186,8 +186,6 @@ llvmStdenv.mkDerivation (finalAttrs: {
     description = "Column-oriented database management system";
     license = licenses.asl20;
     maintainers = with maintainers; [
-      orivej
-      mbalatsko
       thevar1able
     ];
 
