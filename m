From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prometheus-pushgateway: Add changelog
Date: Thu, 13 Nov 2025 16:27:46 +0000
Message-ID: <461299.patch.8aa0295e8e9e@nixpkgs.nixlore.dev>
In-Reply-To: <461299@nixpkgs.nixlore.dev>
References: <461299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461299/commits/8aa0295e8e9e80287b71c84af1a5e128a9ceb461
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-pushgateway/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prometheus-pushgateway/package.nix b/pkgs/by-name/pr/prometheus-pushgateway/package.nix
index c3a3c8e50fd5..8144d6ca2b96 100644
--- a/pkgs/by-name/pr/prometheus-pushgateway/package.nix
+++ b/pkgs/by-name/pr/prometheus-pushgateway/package.nix
@@ -42,6 +42,7 @@ buildGoModule (finalAttrs: {
     description = "Allows ephemeral and batch jobs to expose metrics to Prometheus";
     mainProgram = "pushgateway";
     homepage = "https://github.com/prometheus/pushgateway";
+    changelog = "https://github.com/prometheus/pushgateway/releases/tag/v${finalAttrs.version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ benley ];
   };
