From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-squid-exporter: set mainProgram
Date: Fri, 10 Jul 2026 11:30:45 +0000
Message-ID: <540299.patch.d3883d087029@nixpkgs.nixlore.dev>
In-Reply-To: <540299@nixpkgs.nixlore.dev>
References: <540299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540299/commits/d3883d08702963c1d0e40ec06c2d9d964709d4fd
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-squid-exporter/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prometheus-squid-exporter/package.nix b/pkgs/by-name/pr/prometheus-squid-exporter/package.nix
index 40be646bdb98..93ebc6366d6c 100644
--- a/pkgs/by-name/pr/prometheus-squid-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-squid-exporter/package.nix
@@ -20,6 +20,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Squid Prometheus exporter";
     homepage = "https://github.com/boynux/squid-exporter";
+    mainProgram = "squid-exporter";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ srhb ];
   };
